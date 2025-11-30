"use client";

import React, { useEffect, useState } from "react";
import Link from "next/link";
import { useRouter, usePathname } from "next/navigation"; // usePathname عشان يحدث النافبار لما تتنقل
import Cookies from "js-cookie";
import toast from "react-hot-toast";

const Navbar = () => {
    const router = useRouter();
    const pathname = usePathname(); // هذا يخلي النافبار يحس بتغيير الصفحة
    const [isLoggedIn, setIsLoggedIn] = useState(false);

    // كل ما تتغير الصفحة، شيك هل الرجال مسجل دخول ولا لا
    useEffect(() => {
        const token = Cookies.get("token");
        if (token) {
            setIsLoggedIn(true);
        } else {
            setIsLoggedIn(false);
        }
    }, [pathname]); // [pathname] تعني: نفذ الكود كل ما تغير الرابط

    const handleLogout = () => {
        Cookies.remove("token");
        setIsLoggedIn(false); // نحدث الحالة فوراً
        toast.success("User logged out");
        router.push("/auth");
    };

    return (
        <nav className="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
            <div className="container">
                <Link className="navbar-brand" href="/">MyNextApp</Link>
                
                <button 
                    className="navbar-toggler" 
                    type="button" 
                    data-bs-toggle="collapse" 
                    data-bs-target="#navbarNav"
                    suppressHydrationWarning
                >
                    <span className="navbar-toggler-icon"></span>
                </button>

                <div className="collapse navbar-collapse" id="navbarNav">
                    <ul className="navbar-nav ms-auto">
                        
                        {/* رابط الصفحة الرئيسية دايماً موجود */}
                        <li className="nav-item">
                            <Link className="nav-link" href="/">Home</Link>
                        </li>

                        {/* إذا كان مسجل دخول: اعرض له الداشبورد والخروج */}
                        {isLoggedIn ? (
                            <>
                                <li className="nav-item">
                                    <Link className="nav-link active" href="/dashboard">Dashboard</Link>
                                </li>
                                <li className="nav-item">
                                    <button 
                                        onClick={handleLogout} 
                                        suppressHydrationWarning
                                        className="btn btn-danger ms-2"
                                    >
                                        Logout
                                    </button>
                                </li>
                            </>
                        ) : (
                            /* إذا كان غير مسجل: اعرض له الدخول فقط */
                            <li className="nav-item">
                                <Link className="nav-link" href="/auth">Login</Link>
                            </li>
                        )}

                    </ul>
                </div>
            </div>
        </nav>
    );
};

export default Navbar;