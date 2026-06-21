import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_project_getx/config/routes/app_routes.dart';
import 'package:flutter_project_getx/config/theme/theme_style.dart';
import 'package:flutter_project_getx/modules/shop/home/controller/home_controller.dart';
import 'package:flutter_project_getx/modules/shop/product/product_detail.dart';
import 'package:flutter_project_getx/widgets/dismiss_keyboard_wrapper.dart';
import 'package:flutter_project_getx/widgets/loading_placeholder.dart';
import 'package:flutter_project_getx/widgets/shop_card_decoration.dart';
import 'package:flutter_project_getx/widgets/shop_home_app_bar.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return DismissKeyboardWrapper(
      child: Scaffold(
        body: DefaultTabController(length: 3, child: _buildBodyNested),
      ),
    );
  }

  get _buildBodyNested {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          ShopHomeAppBar(
            onNotificationPressed: () {
              RouteView.notification.go(
                parameters: {'id': '6', 'name': 'Sithy'},
              );
              controller.homeModel.data?.latest?.first.description;
              Get.offAllNamed('/notification');
            },
          ),
        ];
      },
      body: TabBarView(children: [_buildListTab1, _buildList, _buildListTab2]),
    );
  }

  get _buildList {
    List<String> title = ['Popular', 'Latest'];
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: title.length,
      itemBuilder: (context, index) {
        var popularData = controller.homeModel.data?.popular;
        var latestData = controller.homeModel.data?.latest;
        return Padding(
          padding: const EdgeInsets.only(top: 20, left: 20),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title[index]),
              index == 0
                  ? SingleChildScrollView(
                    clipBehavior: Clip.none,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        popularData?.length ?? 0,
                        (index) => GestureDetector(
                          onTap: () {
                            Get.to(ItemDetail(id: 0, index: index));
                          },
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              Container(
                                height: 200,
                                width: 150,
                                margin: EdgeInsets.only(right: 20),
                                decoration: ShopCardDecoration.imageCard(
                                  image: NetworkImage(
                                    popularData?[index].image ?? '',
                                  ),
                                ),
                              ),
                              Container(
                                alignment: Alignment.center,
                                height: 30,
                                width: 150,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.8),
                                ),
                                child: Text(
                                  popularData?[index].name ?? '',
                                  style: TextStyle(
                                    color: Colors.cyan,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                  : GestureDetector(
                    onTap: () {
                      Get.to(ItemDetail(id: 1, index: index));
                    },
                    child: Column(
                      children: List.generate(
                        latestData?.length ?? 0,
                        (index) => Container(
                          height: 168,
                          margin: EdgeInsets.only(bottom: 20, right: 20),
                          decoration: ShopCardDecoration.imageCard(
                            image: NetworkImage(
                              '${latestData?[index].image}',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }

  get _buildListTab1 {
    List<String> title = ['Popular', 'Latest'];
    return SmartRefresher(
      controller: controller.refreshController.value,
      onRefresh: controller.onRefresh,
      header: WaterDropHeader(),
      child: Obx(
        () =>
            controller.lodaing.value
                ? LoadingPlaceholder(titles: title)
                : ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: title.length,
                  itemBuilder: (context, index) {
                    var dataImage = controller.productModels.products;
                    return Padding(
                      padding: const EdgeInsets.only(top: 20, left: 20),
                      child: Column(
                        spacing: 20,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title[index]),
                          index == 0
                              ? Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  SingleChildScrollView(
                                    clipBehavior: Clip.none,
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: List.generate(
                                        dataImage?.length ?? 0,
                                        (index) => GestureDetector(
                                          onTap: () {
                                            Get.to(
                                              ItemDetail(id: 0, index: index),
                                            );
                                          },
                                          child: Stack(
                                            alignment: Alignment.bottomLeft,
                                            children: [
                                              CachedNetworkImage(
                                                height: 200,
                                                width: 150,
                                                imageUrl:
                                                    dataImage?[index]
                                                        .images?[0] ??
                                                    '',
                                                imageBuilder:
                                                    (
                                                      context,
                                                      imageProvider,
                                                    ) => Container(
                                                      margin: EdgeInsets.only(
                                                        right: 15,
                                                      ),
                                                      decoration:
                                                          ShopCardDecoration
                                                              .imageCard(
                                                                image:
                                                                    imageProvider,
                                                              ),
                                                    ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        Icon(Icons.error),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: -20,
                                    child: Container(
                                      height: 200,
                                      width: 70,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.white,
                                            blurRadius: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              )
                              : GestureDetector(
                                onTap: () {
                                  Get.to(ItemDetail(id: 1, index: index));
                                },
                                child: Column(
                                  children: List.generate(
                                    dataImage?.length ?? 0,
                                    (index) => Stack(
                                      children: [
                                        Container(
                                          height: 168,
                                          margin: EdgeInsets.only(
                                            bottom: 20,
                                            right: 20,
                                          ),
                                          decoration:
                                              ShopCardDecoration.imageCard(
                                                image: NetworkImage(
                                                  dataImage?[index]
                                                          .images?[0] ??
                                                      '',
                                                ),
                                                fit: BoxFit.fitHeight,
                                              ),
                                        ),
                                        Positioned(
                                          bottom: 30,
                                          left: 10,
                                          child: SizedBox(
                                            width: 100,
                                            child: Text(
                                              dataImage?[index].title ?? '',
                                              style: TextStyle(
                                                color:
                                                    AppTheme
                                                        .primarySwatch
                                                        .shade900,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                        ],
                      ),
                    );
                  },
                ),
      ),
    );
  }

  get _buildListTab2 {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Obx(
        () =>
            controller.loading
                ? SizedBox()
                : Column(
                  spacing: 20,
                  children: [
                    TextField(controller: controller.textEditingController),
                    ElevatedButton(
                      onPressed: () {
                        controller.setTextValue(
                          controller.textEditingController.text,
                        );
                        controller.textEditingController.clear();
                      },
                      child: Text('Save'),
                    ),
                    Text('Local Storage: ${controller.getTextValue}'),
                    Text('Token: ${controller.getToken}'),
                    ElevatedButton(
                      onPressed: () async {
                        await controller.authService.removeToken();
                        var token =
                            await controller.authService.getAccessToken();
                        controller.setToken(token);
                      },
                      child: Text('Delect'),
                    ),
                  ],
                ),
      ),
    );
  }
}
