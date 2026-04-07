package vn.edu.hcmuaf.fit.bookstore.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/policy")
public class PolicyController{

    @GetMapping
    public String showPolicyPage() {
        return "policy";
    }

}