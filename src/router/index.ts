import { createRouter, createWebHistory } from "vue-router";
import userManagement from "./userManagement";
import reportManagement from "./reportManagement";
import operationManagement from "./operationManagement";

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [...userManagement, ...reportManagement, ...operationManagement],
});

export default router;
