require "test_helper"

class CrystalPasswordLockAnalysisTest < RosettaTest
  track "crystal"
  exercise "password-lock"

  def test_does_not_reuse_encrypt
    expected = [
      [
        "crystal.general.reuse (actionable)",
        { concept: "function", item_1: "PasswordLock#unlock?", item_2: "PasswordLock#encrypt" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      class PasswordLock
        def encrypt(password)
          password.reverse
        end

        def unlock?(password)
          @password == password.reverse
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class PasswordLock
        def encrypt(password)
          password.reverse
        end

        def unlock?(password)
          @password == encrypt(password)
        end
      end
    SOLUTION
  end
end
