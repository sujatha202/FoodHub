package com.tap.DAO;

import java.util.List;
import com.tap.model.Menu;

public interface MenuDAO {

    int addMenu(Menu menu);

    Menu getMenu(int menuId);

    List<Menu> getAllMenus();
    
    List<Menu> getAllMenusByRestaurant(int restaurantId);

    int updateMenu(Menu menu);

    int deleteMenu(int menuId);
}