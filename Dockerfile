FROM public.ecr.aws/lambda/ruby:4.0.2026.11.24.13 AS tools

# The build also needs node and the tree-sitter CLI, for grammars that don't
# commit their parser.c (marked `generate: true` in grammars.yml). The runtime
# stage doesn't get them.
RUN dnf install gcc git nodejs22 nodejs22-npm -y && \
    npm install -g tree-sitter-cli@0.25.10

ENV GEM_HOME=${LAMBDA_TASK_ROOT}
WORKDIR ${LAMBDA_TASK_ROOT}

FROM tools AS gems

COPY Gemfile Gemfile.lock ./
RUN bundle config set deployment 'true' && \
    bundle config set without 'development test' && \
    bundle install

# The grammars compiled by an earlier build. This is empty unless the build gets
# a folder to use in its place, with `--build-context compiled-grammars=<folder>`,
# as CI's builds do.
FROM scratch AS compiled-grammars

FROM tools AS grammars

COPY grammars.yml ./
COPY bin/build-grammars bin/
RUN --mount=type=bind,from=compiled-grammars,target=/compiled-grammars \
    mkdir -p grammars/build && \
    cp -a /compiled-grammars/. grammars/build/ && \
    ruby bin/build-grammars && \
    rm -rf grammars/src

FROM public.ecr.aws/lambda/ruby:4.0.2026.11.24.13 AS runtime

ENV GEM_HOME=${LAMBDA_TASK_ROOT}
WORKDIR ${LAMBDA_TASK_ROOT}

COPY --from=gems ${LAMBDA_TASK_ROOT}/ ${LAMBDA_TASK_ROOT}/
COPY --from=grammars ${LAMBDA_TASK_ROOT}/grammars/build/ grammars/build/
COPY grammars.yml ./
COPY lib/ lib/

ENV RUBY_YJIT_ENABLE=1

CMD [ "lib/rosetta.Rosetta.process" ]
