package vn.edu.hcmuaf.fit.bookstore.bookstore.automation.tests;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.testng.Assert;
import org.testng.annotations.Test;
import vn.edu.hcmuaf.fit.bookstore.bookstore.automation.pages.common.BaseTest;

import java.util.List;

public class HomePageTest extends BaseTest {

    @Test(priority = 1)
    public void testNewBooksListIsDisplayed() {
        // Tìm tất cả các item trong Owl Carousel của phần "ĐẶC BIỆT"
        List<WebElement> books = driver.findElements(By.cssSelector(".owl-item .product-wrapper"));

        Assert.assertTrue(books.size() > 0, "Danh sách sách mới đang bị trống!");
        System.out.println("Tìm thấy " + books.size() + " cuốn sách mới trên trang chủ.");
    }

    @Test(priority = 2)
    public void testBookPriceFormat() {
        // Kiểm tra xem giá bán có chứa đơn vị tiền tệ 'đ' không
        WebElement firstPrice = driver.findElement(By.cssSelector(".new-sale"));
        String priceText = firstPrice.getText();

        Assert.assertTrue(priceText.contains("đ"), "Giá sách không hiển thị đúng định dạng tiền tệ Việt Nam!");
    }

    @Test(priority = 3)
    public void testRedirectToBookDetail() {
        WebElement detailLink = driver.findElement(By.cssSelector(".action-view"));
        String expectedUrlPart = "book-detail?id=";

        detailLink.click();

        String currentUrl = driver.getCurrentUrl();
        Assert.assertTrue(currentUrl.contains(expectedUrlPart), "Không chuyển hướng đúng đến trang chi tiết sách!");
    }
}