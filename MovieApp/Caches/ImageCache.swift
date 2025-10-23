//
//  ImageCache.swift
//  MovieApp
//
//  Created by admin on 13/10/25.
//

import UIKit

// 1. Tạo cache toàn cục
let imageCache = NSCache<NSString, UIImage>()

func loadImage(from urlString: String, into imageView: UIImageView, placeholder: UIImage? = nil) {
    // Đặt placeholder trước
    imageView.image = placeholder
    
    // Kiểm tra cache
    if let cachedImage = imageCache.object(forKey: urlString as NSString) {
        imageView.image = cachedImage
        return
    }
    
    // Nếu chưa có cache, tải từ URL
    guard let url = URL(string: urlString) else { return }
    
    URLSession.shared.dataTask(with: url) { data, response, error in
        // Kiểm tra dữ liệu hợp lệ
        guard let data = data, let image = UIImage(data: data), error == nil else { return }
        
        // Lưu vào cache
        imageCache.setObject(image, forKey: urlString as NSString)
        
        // Cập nhật UI trên main thread
        DispatchQueue.main.async {
            imageView.image = image
        }
    }.resume()
}
