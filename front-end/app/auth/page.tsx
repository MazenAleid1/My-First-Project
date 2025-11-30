"use client";

import React, { useState, useEffect } from "react";
import { myAppHook } from "@/context/AppProvidere";
import { useRouter } from "next/navigation";
import Cookies from "js-cookie";

const Auth = () => {
    const router = useRouter();
    const { login, register, isLoading } = myAppHook(); // استدعينا الهوك
    const [isLogin, setIsLogin] = useState(true);

    const [formData, setFormData] = useState({
        name: "",
        email: "",
        password: "",
        password_confirmation: ""
    });

    // التوجيه التلقائي إذا كان مسجل دخول
    useEffect(() => {
        const token = Cookies.get("token"); // نفس الاسم الموحد
        if (token) {
            router.push("/dashboard");
            return
            
        }
    }, [router]);

    const handleOnChangeInput = (event: React.ChangeEvent<HTMLInputElement>) => {
        setFormData({
            ...formData,
            [event.target.name]: event.target.value
        });
    };

    const handleFromSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
        event.preventDefault();

        if (isLogin) {
            await login(formData.email || "", formData.password || "");
        } else {
            await register(
                formData.name || "",
                formData.email || "",
                formData.password || "",
                formData.password_confirmation || ""
            );
        }
    };

    return (
        <div className="container d-flex justify-content-center align-items-center vh-100">
            <div className="card p-4" style={{ width: "400px" }}>
                <h3 className="text-center">{isLogin ? "Login" : "Register"}</h3>
                
                <form onSubmit={handleFromSubmit}>
                    
                    {!isLogin && (
                        <input
                            suppressHydrationWarning
                            className="form-control mb-2"
                            name="name"
                            type="text"
                            placeholder="Name"
                            onChange={handleOnChangeInput}
                        />
                    )}

                    <input
                        suppressHydrationWarning
                        className="form-control mb-2"
                        name="email"
                        type="email"
                        placeholder="Email"
                        onChange={handleOnChangeInput}
                    />

                    <input
                        suppressHydrationWarning
                        className="form-control mb-2"
                        name="password"
                        type="password"
                        placeholder="Password"
                        onChange={handleOnChangeInput}
                    />

                    {!isLogin && (
                        <input
                            suppressHydrationWarning
                            className="form-control mb-2"
                            name="password_confirmation"
                            type="password"
                            placeholder="Confirm Password"
                            onChange={handleOnChangeInput}
                        />
                    )}

                    <button 
                        suppressHydrationWarning
                        className="btn btn-primary w-100" 
                        type="submit" 
                        disabled={isLoading}
                    >
                        {isLoading ? "Loading..." : (isLogin ? "Login" : "Register")}
                    </button>
                </form>

                <p className="mt-3 text-center">
                    {isLogin ? "Don't have an account?" : "Already have an account?"}{" "}
                    <span
                        style={{ cursor: "pointer", color: "blue", textDecoration: "underline" }}
                        onClick={() => setIsLogin(!isLogin)}
                    >
                        {isLogin ? "Register" : "Login"}
                    </span>
                </p>
            </div>
        </div>
    );
};

export default Auth;