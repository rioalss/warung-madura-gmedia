class Url {
  static const baseURL = "https://mas-pos.appmedia.id/api/v1/";

  static List<String> excludedPath = [
    auth(AuthEndpoint.login),
  ];

  static String auth(AuthEndpoint authEndpoint) {
    switch (authEndpoint) {
      case AuthEndpoint.login:
        return "login";
      case AuthEndpoint.logout:
        return "logout";
    }
  }

  static String profile(ProfileEndpoint profileEndpoint) {
    switch (profileEndpoint) {
      case ProfileEndpoint.getProfile:
        return "profile";
    }
  }

  static String category(CategoryEndpoint categoryEndpoint,
      {String? idCategory}) {
    switch (categoryEndpoint) {
      case CategoryEndpoint.getCategory:
        return "category";
      case CategoryEndpoint.createCategory:
        return "category";
      case CategoryEndpoint.getCategoryById:
        return "category/$idCategory";
      case CategoryEndpoint.updateCategoryById:
        return "category/$idCategory";
      case CategoryEndpoint.deleteCategoryById:
        return "category/$idCategory";
    }
  }

  static String product(ProductEndpoint productEndpoint, {String? idProduct}) {
    switch (productEndpoint) {
      case ProductEndpoint.createProduct:
        return "product";
      case ProductEndpoint.getProduct:
        return "product";
      case ProductEndpoint.getProductById:
        return "product/$idProduct";
      case ProductEndpoint.deleteProductById:
        return "product/$idProduct";
      case ProductEndpoint.updateProductById:
        return "product/update/$idProduct";
    }
  }
}

enum AuthEndpoint {
  login,
  logout,
}

enum ProfileEndpoint {
  getProfile,
}

enum CategoryEndpoint {
  getCategory,
  createCategory,
  getCategoryById,
  updateCategoryById,
  deleteCategoryById,
}

enum ProductEndpoint {
  getProduct,
  createProduct,
  getProductById,
  updateProductById,
  deleteProductById,
}
