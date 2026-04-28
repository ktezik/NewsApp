//
//  WebViewController.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import UIKit
import WebKit

final class WebViewController: UIViewController {
    
    // MARK: - Private Properies
    
    private let url: URL
    private var webView: WKWebView?
    
    // MAKR: - Initializer
    
    init(url: URL) {
        self.url = url
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupWebView()
        loadURL()
    }
    
    // MARK: - Private Methods
    
    private func setupWebView() {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(webView)
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        self.webView = webView
    }
    
    private func loadURL() {
        guard let webView else { return }
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
}
