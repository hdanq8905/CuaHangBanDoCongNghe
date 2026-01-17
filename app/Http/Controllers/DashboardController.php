<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DB;

class DashboardController extends Controller
{
    public function index(){
        $db = DB::getInstance();
        
        // SỬA TÊN CỘT CHO ĐÚNG VỚI DATABASE
        $options = [
            "columns" => [
                "ID",                   // Sửa: "id" → "ID"
                "Name",                 // Sửa: "name" → "Name"
                "Price",               // Sửa: "price" → "Price"
                "Sale",                // Sửa: "sale" → "Sale"
                "Image",               // Sửa: "image" → "Image"
                "Description",         // Sửa: "description" → "Description"
                "ID_Cate",             // Sửa: "id_category" → "ID_Cate"
                "Tags",                // Sửa: "tags" → "Tags"
                "Status",              // Sửa: "status" → "Status"
                "ID_User",             // Sửa: "id_user" → "ID_User"
                "created_at",          // Sửa: "date_create" → "created_at"
                "updated_at"           // Sửa: "date_update" → "updated_at"
                // Không có cột "id_brand" trong bảng products
            ]
        ];
        
        // Sửa WHERE condition cho đúng tên cột
        $lastest = [
            "where" => "created_at >= DATE_SUB(NOW(), INTERVAL 10 DAY)", // Sửa date_create → created_at
            "limit" => 10,
            "orderBy" => "ID DESC" // Sửa id → ID
        ];
        
        $tempOptions = array_merge($options, $lastest);
        $pr_lastest = $db->getAll('products', $tempOptions); // Sửa 'Products' → 'products' (tên bảng viết thường)
        
        $sale_bests_ = [
            "where" => "Tags LIKE :param", // Sửa tags → Tags
            "params" => [
                ":param" => "%best%",
            ],
            "limit" => 3
        ];
        
        $sale_best = $db->getAll("products", array_merge($options, $sale_bests_));
        
        $sale_ = [
            "where" => "Tags LIKE :param2", // Sửa tags → Tags
            "params" => [
                ":param2" => "%sale%"
            ],
            "limit" => 3
        ];
        
        $pr_sale = $db->getAll("products", array_merge($options, $sale_));
        
        return view('dashboard', compact('pr_lastest', 'sale_best', 'pr_sale'));
    }
}
