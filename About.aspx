<%@ Page Title="" Language="C#" MasterPageFile="~/Master/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Serena.About" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <!-- ========== BREADCRUMB SECTION ========== -->
<div class="breadcrumb-section">
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="#">Home</a></li>
        <li class="breadcrumb-item active" aria-current="page">About Us</li>
      </ol>
    </nav>
    <h1>About Serena's Souvenir Sanctuary</h1>
    <p class="text-muted mb-0">Discover the story behind our handcrafted treasures</p>
</div>

<!-- ========== MAIN ABOUT CONTENT ========== -->
<div class="about-section">
    <div class="row align-items-center">
      <div class="col-lg-6 mb-4 mb-lg-0">
        <div class="about-image">
          <img src="https://placehold.co/600x500/e9ecef/6c757d?text=Our+Workshop" alt="Our Workshop">
        </div>
      </div>
      <div class="col-lg-6">
        <div class="about-content">
          <h2>Our Story</h2>
          <p>Founded in 2015 by Serena Mitchell, Serena's Souvenir Sanctuary began with a simple dream: to preserve the beauty of handcrafted artistry and share it with the world. What started as a small workshop in the heart of the city has grown into a beloved destination for unique, meaningful souvenirs.</p>
          <p>Every piece in our collection tells a story. We collaborate with local artisans from around the globe, ensuring that each item is crafted with care, tradition, and sustainable practices. From hand-carved wooden boxes to intricate jewelry sets, our products are more than just souvenirs—they're memories waiting to be made.</p>
          <p>We believe that the best souvenirs are those that carry the spirit of a place, the warmth of its people, and the skill of its craftsmen. That's why we personally select every item in our collection, traveling to remote villages and bustling markets to find treasures that truly stand out.</p>
          <div class="signature">
            <i class="fas fa-heart me-2" style="color: #ff6b6b;"></i> With love and gratitude,<br>
            <strong>Serena Mitchell</strong> & the Sanctuary Team
          </div>
        </div>
      </div>
  </div>
</div>

<!-- ========== OUR VALUES SECTION ========== -->
<div class="values-section">
    <h2>Our Values</h2>
    <div class="row g-4">
      <div class="col-md-4">
        <div class="value-card">
          <div class="value-icon">
            <i class="fas fa-hand-sparkles"></i>
          </div>
          <h4>Handcrafted Quality</h4>
          <p>Every product is carefully handmade by skilled artisans, ensuring uniqueness and exceptional attention to detail.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="value-card">
          <div class="value-icon">
            <i class="fas fa-globe-americas"></i>
          </div>
          <h4>Sustainable Sourcing</h4>
          <p>We partner with ethical artisans who use eco-friendly materials and fair trade practices.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="value-card">
          <div class="value-icon">
            <i class="fas fa-smile"></i>
          </div>
          <h4>Customer Joy</h4>
          <p>Your happiness is our mission. We're dedicated to finding you the perfect souvenir that brings lasting memories.</p>
        </div>
      </div>
    </div>
</div>

<!-- ========== MEET THE TEAM SECTION ========== -->
<div class="team-section">
    <h2>Meet Our Team</h2>
    <div class="row g-4">
      <div class="col-md-4">
        <div class="team-card">
          <img src="https://placehold.co/400x400/e9ecef/6c757d?text=Serena" alt="Serena Mitchell" class="team-img">
          <div class="card-body">
            <h5>Serena Mitchell</h5>
            <div class="role">Founder & Creative Director</div>
            <p>Passionate about preserving traditional crafts and discovering hidden artistic gems.</p>
            <div class="social-links">
              <a href="#"><i class="fab fa-instagram"></i></a>
              <a href="#"><i class="fab fa-linkedin-in"></i></a>
            </div>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="team-card">
          <img src="https://placehold.co/400x400/e9ecef/6c757d?text=James" alt="James Chen" class="team-img">
          <div class="card-body">
            <h5>James Chen</h5>
            <div class="role">Artisan Liaison</div>
            <p>Travels the world to connect with artisans and bring authentic crafts to our collection.</p>
            <div class="social-links">
              <a href="#"><i class="fab fa-instagram"></i></a>
              <a href="#"><i class="fab fa-twitter"></i></a>
            </div>
          </div>
        </div>
      </div>
      <div class="col-md-4">
        <div class="team-card">
          <img src="https://placehold.co/400x400/e9ecef/6c757d?text=Elena" alt="Elena Rodriguez" class="team-img">
          <div class="card-body">
            <h5>Elena Rodriguez</h5>
            <div class="role">Customer Experience</div>
            <p>Ensures every customer finds their perfect souvenir with warmth and care.</p>
            <div class="social-links">
              <a href="#"><i class="fab fa-instagram"></i></a>
              <a href="#"><i class="fab fa-facebook-f"></i></a>
            </div>
          </div>
        </div>
      </div>
    </div>
</div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ScriptContent" runat="server">
</asp:Content>
