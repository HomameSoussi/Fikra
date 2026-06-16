import { redirect } from "next/navigation";

// Root just routes into the feed; middleware handles auth gating.
export default function Home() {
  redirect("/feed");
}
