//
//  UIimageView+kf.setImage.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 08/03/2022.
//

import UIKit
import Kingfisher

extension UIImageView {
    func setImage(with imageUrl: String?, placeholder: UIImage? = nil, indicatorType: IndicatorType = .activity) {

        var processor: ImageProcessor
        var options: KingfisherOptionsInfo = [
            .backgroundDecode,
            .cacheOriginalImage,
            .transition(.fade(0.3))
        ]
        
        if let placeholder = placeholder {
            options.append(.loadDiskFileSynchronously)
        }
                    
        let sampleSize = CGSize(
            width: self.frame.size.width * UIScreen.main.scale,
            height: self.frame.size.height * UIScreen.main.scale
        )
        processor = DownsamplingImageProcessor(size: sampleSize)
        options.append(.processor(processor))
        
        self.kf.indicatorType = indicatorType
        
        if let urlString = imageUrl, let url = URL(string: urlString) {
            self.kf.setImage(
                with: url,
                placeholder: placeholder,
                options: options,
                completionHandler: { result in
                    switch result {
                    case .success(let value):
                        print("Image loaded successfully: \(value.source.url?.absoluteString ?? "")")
                    case .failure(let error):
                        print("Error loading image: \(error.localizedDescription)")
                    }
                }
            )
        } else {
            self.image = placeholder
        }
    }

    static func clearCache() async {
        await ImageCache.default.clearCache()
    }
}
