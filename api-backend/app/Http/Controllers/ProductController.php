<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class ProductController extends Controller
{
    public function index()
    {
        $user_id = Auth::id(); 
        $products = Product::where("user_id", $user_id)->get();
        
        return response()->json([
            "status" => true,
            "products" => $products
        ]);
    }

   
    public function store(Request $request)
    {
        $request->validate([
            "title" => "required|string|max:255", 
            "description" => "nullable|string",
            "cost" => "required|numeric",
            "banner_image" => "nullable|image|mimes:jpeg,png,jpg,gif|max:2048",
        ]);

        try {
            $imagePath = null;
            if ($request->hasFile('banner_image')) {
                $imagePath = $request->file('banner_image')->store('products', 'public');
            }

            
            Product::create([
                'user_id' => Auth::id(), 
                'title' => $request->title,        // DB Column: title
                'description' => $request->description,
                'cost' => $request->cost,          // DB Column: cost
                'banner_image' => $imagePath       // DB Column: banner_image
            ]);

            return response()->json([
                "status" => true,
                "message" => "Product created successfully"
            ], 201);

        } catch (\Exception $e) {
          
            return response()->json([
                'status' => false,
                'message' => 'Error: ' . $e->getMessage()
            ], 500);
        }
    }

   
    
    public function update(Request $request, Product $Product)
    {
        $validatedData = $request->validate([
            "title" => "required|string",
            "description" => "nullable|string",
            "cost" => "required|numeric",
            "banner_image" => "nullable|image|mimes:jpeg,png,jpg,gif|max:2048",
        ]);

        $data = [
            'title' => $validatedData['title'],
            'description' => $validatedData['description'] ?? null,
            'cost' => $validatedData['cost'],
        ];

        if($request->hasFile("banner_image")){
            if($Product->banner_image){
                Storage::disk("public")->delete($Product->banner_image); 
            }
            $data ["banner_image"] = $request->file("banner_image")->store("products","public");
        }
        
        $Product->update($data); 
        
        return response()->json([
            "status"=>true,
            "message"=>"Product data updated",
        ]); 
    }

    public function destroy(Product $Product)
    {
        if($Product->banner_image){
            Storage::disk("public")->delete($Product->banner_image);
        }
        
        $Product->delete();

        return response()->json([
            "status"=>true,
            "message"=>"Product deleted successfully",
        ]); 
    }
}