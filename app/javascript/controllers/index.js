// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "./application"

import HomeController from "./home_controller"
application.register("home", HomeController)
