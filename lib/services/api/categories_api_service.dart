import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../models/api/product_models.dart';
import '../../core/network/api_response.dart';

part 'categories_api_service.g.dart';

@RestApi()
abstract class CategoriesApiService {
  factory CategoriesApiService(Dio dio, {String baseUrl}) =
      _CategoriesApiService;

  /// Get all categories
  @GET('/categories')
  Future<ApiResponse<List<Category>>> getCategories();

  /// Create category
  @POST('/categories')
  Future<ApiResponse<Category>> createCategory(@Body() CategoryRequest request);

  /// Get category details
  @GET('/categories/{id}')
  Future<ApiResponse<Category>> getCategory(@Path('id') int id);

  /// Update category
  @PUT('/categories/{id}')
  Future<ApiResponse<Category>> updateCategory(
    @Path('id') int id,
    @Body() CategoryRequest request,
  );

  /// Delete category
  @DELETE('/categories/{id}')
  Future<void> deleteCategory(@Path('id') int id);

  /// Get products in category
  @GET('/categories/{id}/products')
  Future<PaginatedResponse<Product>> getCategoryProducts(
    @Path('id') int id, {
    @Query('page') int? page,
    @Query('per_page') int? perPage,
  });
}
