import { auth } from "@/lib/auth";
import { sessionSchema } from "better-auth/db";
import { headers } from "next/headers";
import { redirect } from "next/navigation";
import StudentClientPage from "./student-client";

const StudentsPage = async () => {
   const session  = await auth.api.getSession({
    headers: await headers()
  });
    if (!session) {
      redirect("/auth");
    }
    
  return (
    <div>List of all Students</div>
  )
}

export default StudentsPage
