<%@ Page Title="Product Lookup" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductSearch.aspx.cs" Inherits="ProductLookUpTest.ProductSearch" %>


<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.tailwindcss.com"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mx-auto px-4 py-8 max-w-3xl">
        <h2 class="text-2xl font-bold text-gray-800 mb-6">Product List</h2>
        <div class="mb-6">
            <input type="text" id="searchInput" class="w-full p-2 border border-gray-300 rounded focus:outline-none" placeholder="Search products by name..." />
        </div>
        <div id="results" class="w-full"></div>
    </div>

    <script>
        var baseUrl = '<%= ResolveUrl("~/") %>';
        function loadProducts(searchTerm) {   
            $.ajax({
                url: baseUrl + 'Product/Search',
                type: 'GET',
                data: { name: searchTerm },
                success: function (data) {
                    console.log('Data received:', data);
                    var results = $('#results').empty();
                    if (data.length === 0) {
                        results.append('<p class="text-gray-600 p-4">No products found.</p>');
                    } else {
                        $.each(data, function (index, product) {
                            results.append(
                                '<div class="border-b border-gray-200 p-4 hover:bg-gray-50">' +
                                '<strong class="text-gray-800">' + product.Name + '</strong> - $' + product.Price.toFixed(2) +
                                '</div>'
                            );
                        });
                    }
                },
                error: function (xhr, status, error) {
                    console.error('AJAX Error - Status:', status, 'Error:', error, 'Response:', xhr.responseText);
                    $('#results').html('<p class="text-red-600 p-4">Error fetching products: ' + error + '</p>');
                }
            });
        }

        $(document).ready(function () {
            loadProducts('');

            let timeoutId;
            $('#searchInput').on('input', function () {
                var searchTerm = $(this).val().trim();
                clearTimeout(timeoutId); 
                timeoutId = setTimeout(() => {
                    loadProducts(searchTerm);
                }, 300); 
            });
        });
    </script>
</asp:Content>
