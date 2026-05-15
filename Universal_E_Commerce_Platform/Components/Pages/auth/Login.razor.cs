using Microsoft.AspNetCore.Components;

namespace Universal_E_Commerce_Platform.Components.Pages.auth
{
    public partial class Login : ComponentBase
    {
        protected LoginModel model = new();
        protected string message = "";
        protected void LoginUser()
        {
            if (model.Email == "admin@test.com"
                && model.Password == "123")
            {
                message = "Login success";
            }
            else
            {
                message = "Invalid credentials";
            }
        }
        protected class LoginModel
        {
            public string Email { get; set; }
            public string Password { get; set; }
        }
    }
}
