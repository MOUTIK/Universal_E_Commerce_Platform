using Microsoft.AspNetCore.Components;
using System.ComponentModel.DataAnnotations;

namespace Universal_E_Commerce_Platform.Components.Pages.auth
{
    public partial class Login : ComponentBase
    {
        private LoginRequest loginModel = new();
        protected string message = "";
        private bool isProcessing = false;
        [Inject] public NavigationManager Navigation { get; set; }
        private async Task HandleLogin()
        {
            isProcessing = true;

            // Simulate API verification
            await Task.Delay(2000);

            // Redirect on success
            Navigation.NavigateTo("/dashboard");

            isProcessing = false;
        }

        public class LoginRequest
        {
            [Required, EmailAddress]
            public string Email { get; set; } = string.Empty;

            [Required, MinLength(6)]
            public string Password { get; set; } = string.Empty;
        }
    }
}
