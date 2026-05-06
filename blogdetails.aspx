<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="blogdetails.aspx.cs" Inherits="_blogdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
            <!-- Start of Breadcrumbs -->
        <div class="breadcrumb-section bgc-offset mb-full">
            <div class="container">
                <div class="row">
                    <div class="col-12 col-sm-12 col-md-12">
                        <nav class="breadcrumb">
                            <a class="breadcrumb-item" href="index.aspx">Home</a>
                            <a class="breadcrumb-item" href="blog.aspx">Blog</a>
                            <span class="breadcrumb-item active">Blog Details</span>
                        </nav>
                    </div>
                </div> <!-- end of row -->
            </div> <!-- end of container -->
        </div>
        <!-- End of Breadcrumbs -->

        <!-- Start of Main Content Wrapper -->
        <div id="content" class="main-content-wrapper container my-5">
<div class="container my-5">
    <div class="row">
        <!-- Main Blog Column -->
        <div class="col-12 col-lg-12">
            <asp:Repeater ID="rptBlog" runat="server">
                <ItemTemplate>
                    <article class="blog-post post-entry mb-5">
                        <div class="single-post border rounded shadow-sm overflow-hidden">

                            <!-- Post Media -->
                            <div class="post-media position-relative">
                                <figure class="m-0">
                                    <a href='<%# Eval("ImageUrl") %>' data-size="1920x930" class="d-block">
                                        <img src='<%# ResolveUrl("~/Admin/uploads/blog/") + System.IO.Path.GetFileName(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' class="img-fluid w-100">
                                        <div class="image-overlay position-absolute top-0 start-0 w-100 h-100 d-flex align-items-center justify-content-center">
                                            <i class="ion ion-ios-add text-white fs-1"></i>
                                        </div>
                                    </a>
                                </figure>
                            </div>

                            <!-- Post Content -->
                            <div class="post-content p-4">
                                <!-- Title & Meta -->
                                <h3 class="post-title mb-2"><%# Eval("Title") %></h3>
                                <div class="post-meta mb-3 text-muted small">
                                    <span>By <strong><%# Eval("Author") %></strong></span> |
                                    <span>Category: <strong><%# Eval("Category") %></strong></span> |
                                    <span>Posted on <%# Eval("PublishedDate", "{0:MMM dd, yyyy}") %></span> |
                                    <span>Comments: <%# Eval("CommentCount") %></span>
                                </div>

                                <!-- Blog Content -->
                                <div class="post-description mb-3">
                                    <p><%# Eval("Content") %></p>

                                    <!-- Inner Images -->
                                    <div class="row g-3 my-3">
                                        <div class="col-6">
                                            <img src='<%# ResolveUrl("~/Admin/uploads/blog/") + System.IO.Path.GetFileName(Eval("InnerImage1").ToString()) %>' alt="Inner Image" class="img-fluid rounded">
                                        </div>
                                        <div class="col-6">
                                            <img src='<%# ResolveUrl("~/Admin/uploads/blog/") + System.IO.Path.GetFileName(Eval("InnerImage2").ToString()) %>' alt="Inner Image" class="img-fluid rounded">
                                        </div>
                                    </div>

                                    <!-- Quote -->
                                    <blockquote class="blockquote border-start ps-3 ms-2">
                                        <p class="mb-1">"<%# Eval("QuoteText") %>"</p>
                                        <footer class="blockquote-foote"><%# Eval("QuoteAuthor") %></footer>
                                    </blockquote>
                                </div>

                                <!-- Tags -->

                                <!-- Author Box -->
                                <div class="author-box d-flex align-items-center border-top pt-3 mt-3">
                                    <div class="author-image me-3">
                                        <img src='<%# ResolveUrl("~/Admin/uploads/authors/") + System.IO.Path.GetFileName(Eval("AuthorImage").ToString()) %>' alt="<%# Eval("Author") %>" class="rounded-circle" style="width:70px; height:70px; object-fit:cover;">
                                    </div>
                                    <div class="author-description">
                                        <h6>Author: <strong><%# Eval("Author") %></strong></h6>
                                        <p><%# Eval("AuthorBio") %></p>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </article>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Sidebar Column -->
        <div class="col-12 col-lg-4">
            <aside id="secondary">
                <!-- Sidebar widgets like recent posts, categories, tag cloud -->
            </aside>
        </div>
    </div>
</div>

</div>

        <!-- End of Main Content Wrapper -->
</asp:Content>

