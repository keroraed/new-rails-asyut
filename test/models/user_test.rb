require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "user is valid with all attributes" do
    user = User.new(name: "Test User", dob: "1990-01-01", email: "test@example.com", phone_number: "12345678", address: "Cairo")
    assert user.valid?
  end

  test "user is invalid without presence of name, dob, email, or phone_number" do
    user = User.new
    assert_not user.valid?
    assert_includes user.errors[:name], "can't be blank"
    assert_includes user.errors[:dob], "can't be blank"
    assert_includes user.errors[:email], "can't be blank"
    assert_includes user.errors[:phone_number], "can't be blank"
  end

  test "user is invalid with incorrect email format" do
    user = User.new(name: "Test User", dob: "1990-01-01", email: "invalid-email", phone_number: "12345678")
    assert_not user.valid?
    assert_includes user.errors[:email], "is invalid"
  end

  test "user is invalid with duplicate email" do
    existing_user = users(:one)
    duplicate_user = User.new(name: "New User", dob: "1995-05-05", email: existing_user.email, phone_number: "87654321")
    assert_not duplicate_user.valid?
    assert_includes duplicate_user.errors[:email], "has already been taken"
  end
end
