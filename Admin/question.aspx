<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Adminmaster.master" AutoEventWireup="true" CodeFile="question.aspx.cs" Inherits="Admin_question" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        .form-container {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 650px;
            margin: 40px auto;
            overflow: hidden;
        }

        .form-header {
            background: #0062cc;
            color: #fff;
            padding: 18px;
            text-align: center;
            font-size: 24px;
            font-weight: 600;
            margin: 0;
            border-radius: 12px 12px 0 0;
        }

        .form-body {
            padding: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 15px;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: #0062cc;
            box-shadow: 0 0 0 3px rgba(0, 98, 204, 0.2);
        }

        /* Checkbox Styling */
        .checkbox-group {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
            font-size: 15px;
        }

        .checkbox-group input[type="checkbox"] {
            width: auto;
            margin: 0;
            transform: scale(1.1);
        }

        .btn {
            background: #0062cc;
            color: #fff;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            font-size: 17px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: block;
            text-align: center;
            text-decoration: none;
        }

        .btn:hover {
            background: #0051a6;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
        }

        #lblMsg {
            font-size: 15px;
            font-weight: 600;
            margin-top: 15px;
            display: block;
            text-align: center;
            padding: 10px;
            border-radius: 6px;
        }

        .text-success { color: #28a745; background: #d4edda; }
        .text-danger { color: #dc3545; background: #f8d7da; }

        /* Responsive */
        @media (max-width: 576px) {
            .form-body {
                padding: 20px;
            }
            .form-header {
                font-size: 20px;
                padding: 15px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="form-container">
        <div class="form-header">Add FAQ</div>
        <div class="form-body">

            <div class="form-group">
                <label for="txtQuestion">Question:</label>
                <asp:TextBox ID="txtQuestion" runat="server" CssClass="form-control" placeholder="Enter your question" />
            </div>

            <div class="form-group">
                <label for="txtAnswer">Answer:</label>
                <asp:TextBox ID="txtAnswer" TextMode="MultiLine" Rows="5" runat="server" CssClass="form-control" placeholder="Enter the answer" />
            </div>

            <div class="form-group">
                <div class="checkbox-group">
                    <asp:CheckBox ID="chkIsActive" runat="server" Checked="true" />
                    <label for="chkIsActive">Active</label>
                </div>
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Save FAQ" CssClass="btn" OnClick="btnSave_Click" />

            <asp:Label ID="lblMsg" runat="server" CssClass="text-success" Visible="false"></asp:Label>
        </div>
    </div>
</asp:Content>