"use client";

import React, { useEffect, useState, useRef } from "react";
import { myAppHook } from "@/context/AppProvidere";
import { useRouter } from "next/navigation";
import Cookies from "js-cookie";
import axios from "axios";
import toast from "react-hot-toast";
import Swal from "sweetalert2";

const API_URL = process.env.NEXT_PUBLIC_API_URL || "http://127.0.0.1:8000/api";

const Dashboard: React.FC = () => {
    const { isLoading } = myAppHook();
    const router = useRouter();
    
    const [title, setTitle] = useState("");
    const [description, setDescription] = useState("");
    const [cost, setCost] = useState("");
    
    const [products, setProducts] = useState<any[]>([]); 
    const [previewUrl, setPreviewUrl] = useState<string | null>(null);
    const fileInputRef = useRef<HTMLInputElement>(null);

    const [currentProduct, setCurrentProduct] = useState<any>(null); 
    const [isModalOpen, setIsModalOpen] = useState(false); 
    const [editFormData, setEditFormData] = useState<any>({}); 
    const [editPreviewUrl, setEditPreviewUrl] = useState<string | null>(null);
    const editFileInputRef = useRef<HTMLInputElement>(null); 

    const handleImageChange = (e: React.ChangeEvent<HTMLInputElement>) => {
        const file = e.target.files?.[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = () => {
                setPreviewUrl(reader.result as string);
            };
            reader.readAsDataURL(file);
        } else {
            setPreviewUrl(null);
        }
    };
    
    const handleEditImageChange = (e: React.ChangeEvent<HTMLInputElement>) => {
        const file = e.target.files?.[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = () => {
                setEditPreviewUrl(reader.result as string);
            };
            reader.readAsDataURL(file);
        } else {
            if (currentProduct?.banner_image) {
                setEditPreviewUrl(`${API_URL.replace('/api', '')}/storage/${currentProduct.banner_image}`);
            } else {
                setEditPreviewUrl(null);
            }
        }
    };

    const getProducts = async () => {
        const token = Cookies.get("token");
        if (!token) return;

        try {
            const response = await axios.get(`${API_URL}/products`, {
                headers: { "Authorization": `Bearer ${token}` },
            });
            setProducts(response.data.products);
        } catch (error) {
            console.error("Failed to fetch products:", error);
        }
    };

    const handleDelete = async (id: number) => {
        const token = Cookies.get("token");
        if (!token) return;

        const result = await Swal.fire({
            title: "Are you sure?",
            text: "You won't be able to revert this!",
            icon: "warning",
            showCancelButton: true,
            confirmButtonColor: "#dc3545",
            cancelButtonColor: "#6c757d",
            confirmButtonText: "Yes, delete it!"
        });

        if (result.isConfirmed) {
            try {
                await axios.delete(`${API_URL}/products/${id}`, {
                    headers: { "Authorization": `Bearer ${token}` },
                });
                Swal.fire({
                    title: "Deleted!",
                    text: "Your product has been deleted.",
                    icon: "success"
                });
                getProducts();
            } catch (error) {
                toast.error("Failed to delete product");
            }
        }
    };

    const handleEdit = (product: any) => {
        setCurrentProduct(product);
        setEditFormData({ 
            title: product.title, 
            description: product.description,
            cost: product.cost 
        });
        if (product.banner_image) {
            setEditPreviewUrl(`${API_URL.replace('/api', '')}/storage/${product.banner_image}`);
        } else {
            setEditPreviewUrl(null);
        }
        setIsModalOpen(true); 
    };
    
    const handleUpdateSubmit = async () => {
        const token = Cookies.get("token");
        if (!currentProduct || !token) return;

        const formData = new FormData();
        formData.append("title", editFormData.title);
        formData.append("description", editFormData.description);
        formData.append("cost", editFormData.cost);
        formData.append("_method", "PUT"); 

        if (editFileInputRef.current && editFileInputRef.current.files && editFileInputRef.current.files[0]) {
            formData.append("banner_image", editFileInputRef.current.files[0]);
        }

        try {
            await axios.post(`${API_URL}/products/${currentProduct.id}`, formData, {
                headers: {
                    "Authorization": `Bearer ${token}`,
                    "Content-Type": "multipart/form-data" 
                },
            });
            toast.success("Product updated successfully");
            setIsModalOpen(false); 
            getProducts(); 
        } catch (error: any) {
            toast.error("Update failed");
            console.error(error);
        }
    };


    useEffect(() => {
        const token = Cookies.get("token");
        if (!token) {
            router.push("/auth");
        } else {
             getProducts(); 
        }
    }, [router]);


    const handleFromSubmit = async (event: React.FormEvent<HTMLFormElement>) => {
        event.preventDefault();

        const token = Cookies.get("token");

        if (!token) {
            toast.error("You are not logged in!");
            router.push("/auth");
            return;
        }

        const formData = new FormData();
        formData.append("title", title);
        formData.append("description", description);
        formData.append("cost", cost);

        if (fileInputRef.current && fileInputRef.current.files && fileInputRef.current.files[0]) {
            formData.append("banner_image", fileInputRef.current.files[0]);
        }

        try {
            await axios.post(`${API_URL}/products`, formData, {
                headers: {
                    "Authorization": `Bearer ${token}`, 
                    "Content-Type": "multipart/form-data"
                }
            });

            toast.success("Product created successfully"); 

            setTitle("");
            setDescription("");
            setCost("");
            if (fileInputRef.current) fileInputRef.current.value = "";
            setPreviewUrl(null); 
            getProducts(); 
        } catch (error: any) {
            const message = error.response?.data?.message || "Failed to add product";
            toast.error(message);
        }
    };

    return (
        <div className="container mt-4">
            <div className="row">
                
                <div className="col-md-6">
                    <div className="card p-4">
                        <h4>Add Product</h4>
                        <form onSubmit={handleFromSubmit}>
                            
                            <input 
                                className="form-control mb-2" 
                                placeholder="Title" 
                                value={title}
                                onChange={(e) => setTitle(e.target.value)}
                                required 
                            />
                            
                            <textarea 
                                className="form-control mb-2" 
                                placeholder="Description" 
                                value={description}
                                onChange={(e) => setDescription(e.target.value)}
                                required 
                            />
                            
                            <input 
                                className="form-control mb-2" 
                                placeholder="Cost" 
                                type="number" 
                                value={cost}
                                onChange={(e) => setCost(e.target.value)}
                                required 
                            />
                            
                            {previewUrl && (
                                <img
                                    src={previewUrl}
                                    alt="Product Preview"
                                    style={{ width: "100px", height: "100px", objectFit: "cover", marginBottom: "10px", border: "1px solid #ccc" }}
                                />
                            )}
                            
                            <input 
                                className="form-control mb-2" 
                                type="file" 
                                id="bannerInput"
                                ref={fileInputRef}
                                onChange={handleImageChange}
                            />

                            <button className="btn btn-primary w-100" type="submit">
                                Add Product
                            </button>
                        </form>
                    </div>
                </div>

                <div className="col-md-6">
                    <table className="table table-bordered">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Title</th>
                                <th>Banner</th>
                                <th>Cost</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            {products.length === 0 ? (
                                <tr><td colSpan={5} className="text-center">No products found.</td></tr>
                            ) : (
                                products.map((product) => (
                                    <tr key={product.id}>
                                        <td>{product.id}</td>
                                        <td>{product.title}</td>
                                        <td>
                                            {product.banner_image ? (
                                                <img 
                                                    src={`${API_URL.replace('/api', '')}/storage/${product.banner_image}`} 
                                                    alt={product.title} 
                                                    style={{ width: "50px", height: "50px", objectFit: "cover" }} 
                                                />
                                            ) : (
                                                "N/A"
                                            )}
                                        </td>
                                        <td>${product.cost}</td>
                                        <td>
                                            <button 
                                                onClick={() => handleEdit(product)}
                                                className="btn btn-warning btn-sm me-2"
                                            >
                                                Edit
                                            </button>
                                            <button 
                                                onClick={() => handleDelete(product.id)}
                                                className="btn btn-danger btn-sm"
                                            >
                                                Delete
                                            </button>
                                        </td>
                                    </tr>
                                ))
                            )}
                        </tbody>
                    </table>
                </div>

            </div>
            
            {isModalOpen && currentProduct && (
                <>
                    <div className="modal-backdrop show"></div> 
                    
                    <div className="modal d-block" tabIndex={-1} role="dialog" style={{ display: 'block' }}>
                        <div className="modal-dialog modal-dialog-centered">
                            <div className="modal-content">
                                <div className="modal-header">
                                    <h5 className="modal-title">Edit Product: {currentProduct.title}</h5>
                                    <button 
                                        type="button" 
                                        className="btn-close" 
                                        onClick={() => setIsModalOpen(false)}
                                    ></button>
                                </div>
                                <div className="modal-body">
                                    <form>
                                        <label className="form-label">Title</label>
                                        <input 
                                            className="form-control mb-2" 
                                            value={editFormData.title || ''} 
                                            onChange={(e) => setEditFormData({ ...editFormData, title: e.target.value })} 
                                            placeholder="Title"
                                        />
                                        
                                        <label className="form-label">Description</label>
                                        <textarea 
                                            className="form-control mb-2" 
                                            value={editFormData.description || ''} 
                                            onChange={(e) => setEditFormData({ ...editFormData, description: e.target.value })} 
                                            placeholder="Description"
                                        />
                                        
                                        <label className="form-label">Cost</label>
                                        <input 
                                            className="form-control mb-2" 
                                            type="number"
                                            value={editFormData.cost || ''} 
                                            onChange={(e) => setEditFormData({ ...editFormData, cost: e.target.value })} 
                                            placeholder="Cost"
                                        />

                                        <label className="form-label">Banner Image</label>
                                        {editPreviewUrl && (
                                            <img
                                                src={editPreviewUrl}
                                                alt="Product Preview"
                                                style={{ width: "100px", height: "100px", objectFit: "cover", marginBottom: "10px", border: "1px solid #ccc" }}
                                            />
                                        )}
                                        
                                        <input 
                                            className="form-control mb-2" 
                                            type="file" 
                                            id="editBannerInput"
                                            ref={editFileInputRef}
                                            onChange={handleEditImageChange}
                                        />

                                        <button 
                                            type="button" 
                                            onClick={handleUpdateSubmit} 
                                            className="btn btn-primary w-100 mt-3"
                                        >
                                            Save Changes
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </>
            )}
        </div>
    );
}

export default Dashboard;