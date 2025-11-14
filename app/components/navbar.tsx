'use client'

import Link from "next/link";
import { GiTeacher } from "react-icons/gi";
import { auth } from "@/lib/auth"; 

type Session =typeof auth.$Infer.Session;

const NavBar = ({session}:{session: Session | null}) => {
    return (
        <div className='w-full top bg-cyan-500 px-4 py-2 items-center'>
            <div className="flex justify-between items-end">
                <div className="flex items-center">
                    <Link href={"/"}>
                        <GiTeacher className="text-7xl" />
                    </Link>
                    <span className="text-2xl">Masomo Bora School</span>
                </div>

                <div className="space-x-2 items-center">
                    {session &&  <Link className="border border-gray-100 bg-purple-500" href={'/dashboard'}>Dashboard</Link>}
                    
                    {!session && <Link className="border  border-gray-100 bg-purple-500" href={'/auth'}>Sign In</Link>}
                </div>
            </div>
        </div>
    )
}

export default NavBar