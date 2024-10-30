// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "./application"

import DemContractController from "./dem_contract_controller"
application.register("dem_contract", DemContractController)
