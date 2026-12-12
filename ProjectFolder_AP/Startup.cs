using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(ProjectFolder_AP.Startup))]
namespace ProjectFolder_AP
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}
