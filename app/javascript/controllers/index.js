const ENV = document.querySelector('meta[name="rails-env"]').getAttribute("content");

let ApplicationPath, HomeControllerPath;

if (ENV === "production") {
  ApplicationPath = "controllers/application";
  HomeControllerPath = "controllers/home_controller";
} else {
  ApplicationPath = "./application";
  HomeControllerPath = "./home_controller";
}

// 動的 import は別々に解決
import(ApplicationPath).then((ApplicationModule) => {
  const { application } = ApplicationModule;

  import(HomeControllerPath).then((HomeControllerModule) => {
    const HomeController = HomeControllerModule.default;
    application.register("home", HomeController);
  }).catch((error) => {
    console.error(`Error loading HomeController: ${error}`);
  });

}).catch((error) => {
  console.error(`Error loading ApplicationPath: ${error}`);
});
