using Microsoft.AspNetCore.Components;
using System.ComponentModel.DataAnnotations;

namespace Universal_E_Commerce_Platform.Components.Pages.auth
{

    public partial class Login : ComponentBase
    {
        private LoginRequest loginModel = new();
        private bool isProcessing = false;

        [Inject] public NavigationManager Navigation { get; set; }

        // List simulating your hot product features inside the loop
        private List<ProductShowcase> ShowcasedProducts { get; set; } = new()
    {
        new ("Minimalist Chair", "$240", "Ergonomic leather minimalist design.", "https://www.smartideachairs.com/uploads/6/6/7/1/6671322/s817974333623640066_p225_i2_w2048.png", "Furniture"),
        new ("Smart Watch V2", "$199", "OLED display with health statistics tracking.", "https://nztech.ma/wp-content/uploads/2024/04/Simple-Product-Watch-2.png", "Gadgets"),
        new ("Wireless Audio Pro", "$350", "Active noise cancelling luxury headset.", "https://son-video-avenue.ma/wp-content/uploads/2024/02/wireless-multiroom-speaker-C5MkII-black-front-airplay2-google-cast-chromecast-AudioPro-1.png", "Audio")
    };

        private async Task HandleLogin()
        {
            isProcessing = true;
            await Task.Delay(1500); // Simulate API validation
            Navigation.NavigateTo("/dashboard");
            isProcessing = false;
        }

        public class LoginRequest
        {
            [Required(ErrorMessage = "Email address is required")]
            [EmailAddress(ErrorMessage = "Invalid email format")]
            public string Email { get; set; } = string.Empty;

            [Required(ErrorMessage = "Password is required")]
            [MinLength(6, ErrorMessage = "Password must be at least 6 characters")]
            public string Password { get; set; } = string.Empty;
        }

        public record ProductShowcase(string Title, string Price, string Description, string ImageUrl, string Category);
    }
}
