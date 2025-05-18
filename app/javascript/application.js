//= require popper
//= require bootstrap
import "@hotwired/turbo-rails"
import "controllers"
import jquery from "jquery";
window.$ = jquery; // グローバルに jQuery を設定
window.jQuery = jquery;
// remember to execute yarn add jquery
import { fas } from '@fortawesome/free-solid-svg-icons'
import { far } from '@fortawesome/free-regular-svg-icons'
import { fab } from '@fortawesome/free-brands-svg-icons'
import { library } from "@fortawesome/fontawesome-svg-core";
import '@fortawesome/fontawesome-free'
library.add(fas, far, fab)
