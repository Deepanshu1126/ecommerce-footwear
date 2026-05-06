<%@ Page Title="Blog" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="blog.aspx.cs" Inherits="_blog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        /* ===============================
   BLOG PAGE BASE STYLES
================================*/
.blog-page {
    padding: 40px 0;
}

.blog-header {
    text-align: center;
    margin-bottom: 40px;
}

.blog-header h1 {
    font-size: 2.5rem;
    margin-bottom: 15px;
    color: #333;
    line-height: 1.2;
}

.blog-header p {
    color: #666;
    max-width: 700px;
    margin: 0 auto;
    font-size: 1rem;
}

/* ===============================
   FILTER BUTTONS
================================*/
.blog-filters {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 30px;
}

.filter-btn {
    padding: 8px 20px;
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 30px;
    cursor: pointer;
    transition: all 0.3s ease;
    font-size: 0.95rem;
}

.filter-btn:hover,
.filter-btn.active {
    background: #007bff;
    color: white;
    border-color: #007bff;
}

/* ===============================
   BLOG GRID
================================*/
.blog-grid-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(330px, 1fr));
    gap: 30px;
    margin-bottom: 50px;
}

.blog-card {
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.05);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    display: flex;
    flex-direction: column;
    height: 100%;
}

.blog-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

/* ===============================
   BLOG IMAGE
================================*/
.post-media {
    position: relative;
    overflow: hidden;
}

.post-media img {
    width: 100%;
    height: 230px;
    object-fit: cover;
    transition: transform 0.5s ease;
}

.blog-card:hover .post-media img {
    transform: scale(1.05);
}

/* Category Tag */
.post-category {
    position: absolute;
    top: 15px;
    left: 15px;
    z-index: 2;
    padding: 0;
    margin: 0;
}

.post-category li {
    display: inline-block;
}

.post-category a {
    background: #CC2121;
    color: white;
    padding: 5px 12px;
    border-radius: 4px;
    font-size: 0.8rem;
    text-decoration: none;
}

/* ===============================
   BLOG CONTENT
================================*/
.post-content {
    padding: 25px;
    display: flex;
    flex-direction: column;
    flex-grow: 1;
}

.post-title {
    font-size: 1.4rem;
    margin-bottom: 12px;
    line-height: 1.4;
}

.post-title a {
    color: #333;
    text-decoration: none;
    transition: color 0.3s ease;
}

.post-title a:hover {
    color: #007bff;
}

.post-excerpt {
    color: #666;
    margin-bottom: 20px;
    flex-grow: 1;
    font-size: 0.95rem;
    line-height: 1.6;
}

/* ===============================
   FOOTER META
================================*/
.post-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: auto;
    border-top: 1px solid #f0f0f0;
    padding-top: 12px;
}

.post-meta {
    color: #888;
    font-size: 0.9rem;
}

.post-meta ul {
    padding: 0;
    margin: 0;
    list-style: none;
    display: flex;
    gap: 15px;
}

.post-more a {
    color: #CC2121;
    text-decoration: none;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 5px;
    transition: 0.3s ease;
}

.post-more a:hover {
    text-decoration: underline;
}

/* ===============================
   PAGINATION
================================*/
.pagination-list {
    display: flex;
    justify-content: center;
    list-style: none;
    padding: 0;
    margin: 30px 0;
    gap: 8px;
    flex-wrap: wrap;
}

.pagination-list li a {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 42px;
    height: 42px;
    border: 1px solid #ddd;
    border-radius: 8px;
    color: #222;
    font-weight: 500;
    background: #fff;
    text-decoration: none;
    transition: 0.3s ease;
}

.pagination-list li.active a {
    background: #B22222;
    color: #fff;
    font-weight: 600;
}

.pagination-list li a:hover {
    background: #CC2121;
    color: #fff;
    transform: translateY(-2px);
}

/* ===============================
   EMPTY STATE
================================*/
.no-posts {
    grid-column: 1 / -1;
    text-align: center;
    padding: 40px;
    background: #f8f9fa;
    border-radius: 10px;
    color: #555;
}

/* ===============================
   RESPONSIVE DESIGN
================================*/
@media (max-width: 992px) {
    .blog-header h1 {
        font-size: 2rem;
    }

    .blog-grid-container {
        gap: 25px;
    }

    .post-media img {
        height: 210px;
    }
}

@media (max-width: 768px) {
    .blog-page {
        padding: 30px 15px;
    }

    .blog-header h1 {
        font-size: 1.8rem;
    }

    .blog-header p {
        font-size: 0.95rem;
    }

    .blog-grid-container {
        grid-template-columns: 1fr;
        gap: 20px;
    }

    .post-content {
        padding: 20px;
    }

    .post-title {
        font-size: 1.2rem;
    }

    .pagination-list li a {
        width: 38px;
        height: 38px;
        font-size: 0.9rem;
    }
}

@media (max-width: 480px) {
    .blog-header h1 {
        font-size: 1.6rem;
    }

    .post-media img {
        height: 190px;
    }

    .filter-btn {
        font-size: 0.85rem;
        padding: 6px 14px;
    }

    .post-content {
        padding: 18px;
    }

    .pagination-list {
        gap: 5px;
    }
}

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Start of Breadcrumbs -->
    <div class="breadcrumb-section bgc-offset mb-full">
        <div class="container">
            <div class="row">
                <div class="col-12 col-sm-12 col-md-12">
                    <nav class="breadcrumb">
                        <a class="breadcrumb-item" href="index.aspx">Home</a>
                        <span class="breadcrumb-item active">Blog</span>
                    </nav>
                </div>
            </div>
        </div>
    </div>
    <!-- End of Breadcrumbs -->

    <!-- Start of Main Content Wrapper -->
    <div id="content" class="main-content-wrapper blog-page">
        <div class="container">

            <!-- Start of Blog Posts Section -->
            <div class="blog-posts-section">
                <div class="blog-grid-container">
                    <asp:Repeater ID="rptBlogs" runat="server">
                        <ItemTemplate>
                            <div class="blog-card">
                                <div class="post-media">
                                    <a href='blogdetails.aspx?id=<%# Eval("BlogId") %>'>
<img src='<%# ResolveUrl("~/Admin/uploads/blog/") 
          + System.IO.Path.GetFileName(Eval("ImageUrl").ToString()) %>'
     alt="Blog" />                                    </a>
                                    <ul class="post-category">
                                        <li><a href='blog.aspx?category=<%# Eval("Category") %>'><%# Eval("Category") %></a></li>
                                    </ul>
                                </div>
                                <div class="post-content">
                                    <h3 class="post-title">
                                        <a href='blogdetails.aspx?id=<%# Eval("BlogId") %>'><%# Eval("Title") %></a>
                                    </h3>
                                    <p class="post-excerpt"><%# Eval("Content").ToString().Length > 100 ? Eval("Content").ToString().Substring(0,100) + "..." : Eval("Content") %></p>
                                    <div class="post-footer">
                                        <div class="post-meta">
                                            <ul>
                                                <li><%# String.Format("{0:MMM dd, yyyy}", Eval("PublishedDate")) %></li>
                                                <li><%# Eval("Author") %></li>
                                            </ul>
                                        </div>
                                        <div class="post-more">
                                            <a href='blogdetails.aspx?id=<%# Eval("BlogId") %>'>Read more <i class="fa fa-angle-double-right"></i></a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="pnlNoPosts" runat="server" Visible="false">
                        <div class="no-posts">
                            <h3>No blog posts found</h3>
                            <p>Check back later for new content.</p>
                        </div>
                    </asp:Panel>
                </div>

                <!-- Pagination -->
                <ul class="pagination-list">
                    <asp:Repeater ID="rptPager" runat="server" OnItemCommand="rptPager_ItemCommand">
                        <ItemTemplate>
                            <li class='<%# Convert.ToBoolean(Eval("Active")) ? "active" : "" %>'>
                                <asp:LinkButton ID="lnkPage" runat="server"
                                    CommandName="Page"
                                    CommandArgument='<%# Eval("PageNumber") %>'
                                    Text='<%# Eval("PageText") %>'></asp:LinkButton>
                            </li>
                        </ItemTemplate>
                    </asp:Repeater>
                </ul>


            </div>
            <!-- End of Blog Posts Section -->
        </div>
    </div>
    <!-- End of Main Content Wrapper -->
</asp:Content>
