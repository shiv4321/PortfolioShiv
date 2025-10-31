<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shivansh Narayan Pandey - AI Developer</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --charcoal: #121212;
            --navy: #0e0e2a;
            --purple: #3b1c63;
            --purple-light: #7129b3;
            --teal: #00d4ff;
            --cyan: #00ffff;
            --text: #eaeaea;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: var(--charcoal);
            color: var(--text);
            overflow-x: hidden;
            scroll-behavior: smooth;
        }

        /* Scroll Progress Bar */
        #scroll-progress {
            position: fixed;
            top: 0;
            left: 0;
            width: 0%;
            height: 4px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            z-index: 10000;
            transition: width 0.1s;
        }

        /* Cursor Trail */
        .cursor-trail {
            position: fixed;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(0,212,255,0.6), transparent);
            pointer-events: none;
            z-index: 9999;
            animation: fadeTrail 0.8s forwards;
        }

        @keyframes fadeTrail {
            to { opacity: 0; transform: scale(2); }
        }

        /* Header */
        header {
            position: fixed;
            top: 0;
            width: 100%;
            background: linear-gradient(135deg, var(--charcoal), var(--purple));
            padding: 20px 50px;
            display: grid;
            grid-template-columns: 2fr 1fr auto;
            gap: 20px;
            align-items: center;
            z-index: 1000;
            transition: all 0.3s;
        }

        header.scrolled {
            background: linear-gradient(135deg, var(--navy), var(--purple-light));
            padding: 15px 50px;
        }

        .logo-section h1 {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-fill-color: transparent;
            letter-spacing: 2px;
        }

        .logo-section p {
            font-size: 0.9rem;
            color: var(--text);
            opacity: 0.8;
            margin-top: 5px;
        }

        .social-icons {
            display: flex;
            gap: 20px;
        }

        .social-icons a {
            color: var(--text);
            font-size: 1.5rem;
            transition: all 0.3s;
            position: relative;
        }

        .social-icons a:hover {
            color: var(--cyan);
            transform: scale(1.2);
            filter: drop-shadow(0 0 15px var(--cyan));
        }

        nav {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        nav a {
            display: inline-block;
            color: var(--text);
            text-decoration: none;
            padding: 8px 20px;
            border-radius: 25px;
            transition: all 0.3s;
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            font-size: 0.9rem;
            text-align: center;
        }

        nav a:hover {
            background: linear-gradient(90deg, var(--purple), var(--purple-light));
            transform: translateY(-2px);
            box-shadow: 0 0 20px rgba(113,41,179,0.5);
        }

        /* Sections */
        section {
            min-height: 100vh;
            padding: 120px 50px 50px;
            position: relative;
        }

        .fade-in {
            opacity: 0;
            transform: translateY(50px);
            transition: all 0.8s;
        }

        .fade-in.visible {
            opacity: 1;
            transform: translateY(0);
        }

        /* About Section */
        #about {
            background: linear-gradient(135deg, var(--navy), var(--charcoal));
            display: flex;
            align-items: center;
            gap: 50px;
            position: relative;
            overflow: hidden;
        }

        #about::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('https://images.unsplash.com/photo-1541339907198-e08756dedf3f?w=1200') center/cover;
            opacity: 0.1;
            filter: blur(3px);
        }

        /* Removed profile picture section */

        .about-content {
            flex: 1;
            position: relative;
            z-index: 1;
        }

        .about-content h2 {
            font-size: 3rem;
            margin-bottom: 20px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .about-content p {
            font-size: 1.1rem;
            line-height: 1.8;
            margin-bottom: 15px;
        }

        .emoji-icon {
            font-size: 1.5rem;
            margin-right: 10px;
        }

        .download-btn {
            margin-top: 30px;
            padding: 15px 40px;
            background: linear-gradient(90deg, var(--purple), var(--purple-light));
            border: 2px solid var(--teal);
            color: var(--text);
            font-size: 1rem;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.3s;
            display: inline-block;
            text-decoration: none;
        }

        .download-btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 30px rgba(0,212,255,0.6);
        }

        /* Current Role Section */
        #current-role {
            background: linear-gradient(135deg, var(--navy), var(--purple));
            position: relative;
            overflow: hidden;
        }

        .role-content {
            max-width: 1000px;
            margin: 0 auto;
            position: relative;
            z-index: 1;
        }

        .role-header {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid rgba(255,255,255,0.1);
        }

        .role-header h3 {
            font-size: 2rem;
            color: var(--cyan);
            margin-bottom: 10px;
        }

        .role-title {
            font-size: 1.2rem;
            color: var(--teal);
            opacity: 0.9;
        }

        .role-details p {
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .achievements-list {
            list-style: none;
            padding: 0;
        }

        .achievements-list li {
            position: relative;
            padding-left: 30px;
            margin-bottom: 20px;
            line-height: 1.6;
        }

        .achievements-list li::before {
            content: '▹';
            position: absolute;
            left: 0;
            color: var(--cyan);
            font-size: 1.2rem;
        }

        /* Education Section */
        #education {
            background: linear-gradient(135deg, var(--navy), var(--charcoal));
        }

        #education h2 {
            font-size: 3rem;
            text-align: center;
            margin-bottom: 60px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .timeline {
            position: relative;
            max-width: 1000px;
            margin: 0 auto;
        }

        .timeline::before {
            content: '';
            position: absolute;
            left: 50%;
            top: 0;
            bottom: 0;
            width: 4px;
            background: linear-gradient(180deg, var(--teal), var(--purple-light));
            transform: translateX(-50%);
        }

        .timeline-item {
            position: relative;
            margin-bottom: 80px;
            opacity: 0;
            transition: all 0.8s;
        }

        .timeline-item.visible {
            opacity: 1;
        }

        .timeline-item:nth-child(odd) {
            transform: translateX(-100px);
        }

        .timeline-item:nth-child(even) {
            transform: translateX(100px);
        }

        .timeline-item.visible {
            transform: translateX(0);
        }

        .timeline-content {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 20px;
            border: 2px solid var(--purple);
            position: relative;
            width: 45%;
            transition: all 0.3s;
        }

        .timeline-item:nth-child(odd) .timeline-content {
            margin-left: 0;
        }

        .timeline-item:nth-child(even) .timeline-content {
            margin-left: 55%;
        }

        .timeline-content:hover {
            border-color: var(--teal);
            box-shadow: 0 0 30px rgba(0,212,255,0.3);
            transform: scale(1.05);
        }

        .timeline-dot {
            position: absolute;
            left: 50%;
            top: 30px;
            width: 20px;
            height: 20px;
            background: var(--teal);
            border-radius: 50%;
            transform: translateX(-50%);
            box-shadow: 0 0 20px var(--teal);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: translateX(-50%) scale(1); }
            50% { transform: translateX(-50%) scale(1.3); }
        }

        .timeline-content h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: var(--cyan);
        }

        .bhu-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 15px;
            margin-top: 20px;
            filter: brightness(0.8);
            transition: all 0.3s;
        }

        .bhu-image:hover {
            filter: brightness(1);
            transform: scale(1.05);
        }

        /* Projects Section */
        #projects {
            background: linear-gradient(135deg, var(--navy), var(--charcoal));
        }

        #projects h2 {
            font-size: 3rem;
            text-align: center;
            margin-bottom: 60px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .projects-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 40px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .project-card {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            border: 2px solid var(--purple);
            transition: all 0.4s;
            position: relative;
            overflow: hidden;
        }

        .project-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(45deg, transparent, rgba(0,212,255,0.1), transparent);
            transform: rotate(45deg);
            transition: all 0.6s;
        }

        .project-card:hover::before {
            left: 100%;
        }

        .project-card:hover {
            transform: translateY(-10px) rotateX(5deg);
            border-color: var(--teal);
            box-shadow: 0 20px 50px rgba(0,212,255,0.3);
        }

        .project-card h3 {
            font-size: 1.6rem;
            margin-bottom: 15px;
            color: var(--cyan);
        }

        .project-card p {
            font-size: 1rem;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .tech-stack {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 20px;
        }

        .tech-badge {
            background: linear-gradient(90deg, var(--purple), var(--purple-light));
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            border: 1px solid var(--teal);
        }

        .project-links {
            display: flex;
            gap: 15px;
        }

        .project-link {
            padding: 10px 25px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            color: var(--charcoal);
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-block;
        }

        .project-link:hover {
            transform: scale(1.1);
            box-shadow: 0 0 20px var(--teal);
        }

        /* Skills Section */
        #skills {
            background: linear-gradient(135deg, var(--charcoal), var(--purple));
        }

        #skills h2 {
            font-size: 3rem;
            text-align: center;
            margin-bottom: 60px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .skills-grid {
            display: flex;
            flex-direction: column;
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .skill-category {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            border: 2px solid var(--purple);
            transition: all 0.4s;
        }

        .skill-category:hover {
            border-color: var(--teal);
            transform: translateY(-5px);
            box-shadow: 0 0 30px rgba(0,212,255,0.3);
        }

        .skill-category h3 {
            font-size: 1.5rem;
            margin-bottom: 20px;
            color: var(--cyan);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .skill-list {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .skill-item {
            background: rgba(255,255,255,0.1);
            padding: 8px 16px;
            border-radius: 15px;
            font-size: 0.9rem;
            transition: all 0.3s;
        }

        .skill-item:hover {
            background: var(--purple-light);
            transform: scale(1.05);
        }        /* Contact Section */
        #contact {
            background: linear-gradient(135deg, var(--navy), #0a3d4a);
            text-align: center;
        }

        #contact h2 {
            font-size: 3rem;
            margin-bottom: 20px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        #contact p {
            font-size: 1.3rem;
            margin-bottom: 40px;
        }

        .contact-form {
            max-width: 600px;
            margin: 0 auto;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 15px 25px;
            background: rgba(255,255,255,0.05);
            border: 2px solid var(--purple);
            border-radius: 30px;
            color: var(--text);
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }

        .form-group textarea {
            border-radius: 20px;
            resize: vertical;
            min-height: 150px;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--teal);
            box-shadow: 0 0 20px rgba(0,212,255,0.3);
        }

        .submit-btn {
            padding: 15px 50px;
            background: linear-gradient(90deg, var(--teal), var(--cyan));
            color: var(--charcoal);
            border: none;
            border-radius: 30px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
        }

        .submit-btn::before {
            content: '✉️';
            position: absolute;
            font-size: 2rem;
            opacity: 0;
            transition: all 0.3s;
        }

        .submit-btn:hover {
            transform: scale(1.1);
            box-shadow: 0 0 30px var(--teal);
        }

        .submit-btn:hover::before {
            opacity: 1;
            animation: float 1s infinite;
        }

        /* Modal */
        .modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(0);
            background: linear-gradient(135deg, var(--purple), var(--purple-light));
            padding: 40px;
            border-radius: 20px;
            border: 2px solid var(--teal);
            z-index: 10001;
            text-align: center;
            transition: all 0.3s;
        }

        .modal.show {
            transform: translate(-50%, -50%) scale(1);
        }

        .modal h3 {
            font-size: 2rem;
            margin-bottom: 15px;
        }

        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.8);
            z-index: 10000;
            opacity: 0;
            pointer-events: none;
            transition: all 0.3s;
        }

        .modal-overlay.show {
            opacity: 1;
            pointer-events: all;
        }

        /* Footer */
        footer {
            background: linear-gradient(135deg, var(--purple), var(--navy), var(--charcoal));
            padding: 50px;
            text-align: center;
            animation: gradientShift 10s ease infinite;
            background-size: 200% 200%;
        }

        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
        }

        footer .social-icons {
            justify-content: center;
            margin-bottom: 20px;
        }

        footer p {
            font-size: 0.95rem;
            opacity: 0.8;
        }

        /* Back to Top Button */
        #back-to-top {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--teal), var(--cyan));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            opacity: 0;
            pointer-events: none;
            transition: all 0.3s;
            z-index: 999;
        }

        #back-to-top.show {
            opacity: 1;
            pointer-events: all;
        }

        #back-to-top:hover {
            transform: scale(1.2) translateY(-5px);
            box-shadow: 0 0 30px var(--teal);
        }

        #back-to-top i {
            font-size: 1.5rem;
            color: var(--charcoal);
        }

        /* Particles */
        .particles {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }

        .particle {
            position: absolute;
            width: 4px;
            height: 4px;
            background: var(--teal);
            border-radius: 50%;
            opacity: 0.3;
            animation: particleFloat 15s infinite;
        }

        @keyframes particleFloat {
            0% { transform: translateY(100vh) translateX(0); }
            100% { transform: translateY(-100vh) translateX(100px); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            header {
                padding: 15px 20px;
                flex-direction: column;
                gap: 15px;
            }

            nav {
                position: relative;
                top: 0;
                right: 0;
                display: flex;
                gap: 10px;
            }

            nav a {
                padding: 8px 15px;
                font-size: 0.9rem;
            }

            #about {
                flex-direction: column;
                text-align: center;
            }

            .profile-pic {
                width: 200px;
                height: 200px;
            }

            .timeline::before {
                left: 20px;
            }

            .timeline-content {
                width: calc(100% - 60px);
                margin-left: 60px !important;
            }

            .timeline-dot {
                left: 20px;
            }

            .projects-grid,
            .skills-grid {
                grid-template-columns: 1fr;
            }

            section {
                padding: 100px 20px 30px;
            }
        }
    </style>
</head>
<body>
    <!-- Scroll Progress Bar -->
    <div id="scroll-progress"></div>

    <!-- Header -->
    <header id="header">
        <div class="logo-section">
            <h1>SHIVANSH NARAYAN PANDEY</h1>
            <p>AI Developer, Enthusiast & Innovator| MCA from BHU </p>
        </div>
        <nav id="nav">
            <a href="#about">About&nbsp;Me</a>
            <a href="#education">Education</a>
            <a href="#projects">Projects</a>
            <a href="#skills">Skills</a>
            <a href="#contact">Contact</a>
        </nav>
        <div class="social-icons">
            <a href="https://www.linkedin.com/in/shivansh-narayan-pandey" target="_blank" title="LinkedIn">
                <i class="fab fa-linkedin"></i>
            </a>
            <a href="mailto:shivanshp983@gmail.com" title="Email">
                <i class="fas fa-envelope"></i>
            </a>
            <a href="https://huggingface.co/Shiv22419" target="_blank" title="Hugging Face">
                <i class="fas fa-face-smile"></i>
            </a>
        </div>
    </header>

    <!-- About Section -->
    <section id="about">
        <div class="particles" id="particles-about"></div>
        <div class="profile-pic">
            <!--<img src="https://via.placeholder.com/300/3b1c63/ffffff?text=SP" alt="Shivansh Narayan Pandey"-->
        </div>
        <div class="about-content fade-in">
            <h2><span class="emoji-icon">👨‍💻</span>About Me</h2>
            <p><span class="emoji-icon">💡</span>As an <b>enthusiastic learner and problem-solver</b>, I am passionate about using technology to create <b>impactful solutions</b>. I enjoy taking on challenges, learning new skills, and applying <b>innovative approaches</b> to bring ideas to life.</p>
            <p><span class="emoji-icon">🧠</span>With hands-on experience in <b>AI-driven models</b>, <b>chatbot development</b>, <b>data analysis</b>, and <b>web technologies</b>, I have built a strong foundation in <b>backend systems</b> and <b>cloud platforms</b>.</p>
            <p><span class="emoji-icon">⚙️</span>I thrive on <b>collaboration</b>, <b>curiosity</b>, and <b>continuous learning</b>, always seeking opportunities to build <b>meaningful</b>, <b>efficient</b>, and <b>scalable solutions</b>. Let's connect and explore the endless possibilities of technology together!</p>
            <a href="#contact" class="download-btn">Get In Touch</a>
        </div>
    </section>

    <!-- Current Role Section -->
    <section id="current-role">
        <div class="particles" id="particles-role"></div>
        <div class="role-content fade-in">
            <h2><span class="emoji-icon">💼</span>Current Role</h2>
            <div class="role-header">
                <h3>Boot & Boost Entrepreneur LLP</h3>
                <p class="role-title"><b>AI Developer Associate</b></p>
            </div>
            <div class="role-details">
                <p>At <b>Boot & Boost Entrepreneur LLP</b>, I contribute to developing and deploying <b>AI-powered solutions</b> that enhance business services and automate workflows.</p>
                <ul class="achievements-list">
                    <li>Developed <b>AI/ML-based projects</b>, including <b>conversational AI chatbots</b> to automate user interactions.</li>
                    <li>Designed, tested, and <b>fine-tuned machine learning models</b> for real-world implementation and performance optimization.</li>
                    <li>Collaborated with cross-functional teams to align <b>AI-driven solutions</b> with business goals and client requirements.</li>
                    <li>Worked on <b>data preprocessing</b>, <b>model training</b>, and validation to ensure accuracy, reliability, and scalability.</li>
                    <li>Automated company services, streamlining internal processes and improving overall efficiency.</li>
                </ul>
            </div>
        </div>
    </section>

    <!-- Education Section -->
    <section id="education">
        <div class="particles" id="particles-edu"></div>
        <h2 class="fade-in">🎓 Education Journey</h2>
        <div class="timeline">
            <div class="timeline-item fade-in">
                <div class="timeline-dot"></div>
                <div class="timeline-content">
                    <h3>🎓 Master of Computer Applications (M.C.A.)</h3>
                    <p><strong>Banaras Hindu University (BHU)</strong></p>
                    <p>Gained hands-on experience with <b>Python</b> programming, <b>Machine Learning</b>, and associated frameworks such as <b>NumPy, Pandas, Matplotlib, and Scikit-learn</b>. Worked on implementing supervised and unsupervised learning models, data preprocessing, and model evaluation. Also explored related technologies including data visualization, statistics for ML, and deep learning concepts using TensorFlow and Keras.</p>
                    <img src="https://github.com/Shivpn/image-/blob/main/BHU%20image1.jpg?raw=true" alt="BHU Campus" class="bhu-image">
                </div>
            </div>
            <div class="timeline-item fade-in">
                <div class="timeline-dot"></div>
                <div class="timeline-content">
                    <h3>🧪 Bachelor of Science (Hons.) in Chemistry</h3>
                    <p><strong>Banaras Hindu University (BHU)</strong></p>
                    <p>Gained exposure to programming fundamentals, data handling, and basic problem-solving using Python and related tools.

</p>
                    <img src="https://github.com/Shivpn/image-/blob/main/BHU%20image.jpg?raw=true" alt="BHU Campus" class="bhu-image">
                </div>
            </div>
        </div>
    </section>

    <!-- Projects Section -->
    <section id="projects">
        <div class="particles" id="particles-projects"></div>
        <h2 class="fade-in">🚀 Featured Live Projects</h2>
        <div class="projects-grid">
            <div class="project-card fade-in">
                <h3>Automating Business Idea Generation & Validation</h3>
                <p>Developed an AI-powered system that automates business idea validation. Users fill a Streamlit form, and the system (powered by Llama 3.3 and Groq API) generates a detailed PDF report via ReportLab.</p>
                <div class="tech-stack">
                    <span class="tech-badge">🐍 Python</span>
                    <span class="tech-badge">Streamlit</span>
                    <span class="tech-badge">🦙 Llama 3.3</span>
                    <span class="tech-badge">⚡ Groq API</span>
                    <span class="tech-badge">ReportLab</span>
                </div>
                <div class="project-links">
                    <a href="https://boot-boost-report.streamlit.app/" target="_blank" class="project-link">Live Demo</a>
                </div>
            </div>

            <div class="project-card fade-in">
                <h3>Business Naming Ecosystem</h3>
                <p>Created a smart ecosystem that generates business names based on user-provided niche descriptions, checks domain availability, and suggests viable options.</p>
                <div class="tech-stack">
                    <span class="tech-badge">🐍 Python</span>
                    <span class="tech-badge">Flask</span>
                    <span class="tech-badge">⚡ Groq API</span>
                    <span class="tech-badge">Domain API</span>
                    <span class="tech-badge">🤗 Hugging Face</span>
                </div>
                <div class="project-links">
                    <a href="https://bootboost.in/panel/business_naming.php" target="_blank" class="project-link">Live Demo</a>
                </div>
            </div>

            <div class="project-card fade-in">
                <h3>AI-Powered Physiotherapy Chatbot</h3>
                <p>Built a conversational chatbot using Llama Model and Groq API to help users with physiotherapy-related questions, providing tailored responses and exercises.</p>
                <div class="tech-stack">
                    <span class="tech-badge">🐍 Python</span>
                    <span class="tech-badge">Streamlit</span>
                    <span class="tech-badge">⚡ Groq API</span>
                    <span class="tech-badge">🦙 Llama Model</span>
                    <span class="tech-badge">🤗 Hugging Face</span>
                </div>
                <div class="project-links">
                    <a href="https://shiv22419-physio-flex.hf.space/" target="_blank" class="project-link">Live Demo</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Skills Section -->
        <!-- Skills Section -->
    <section id="skills">
        <div class="particles" id="particles-skills"></div>
        <h2 class="fade-in">💻 Skills & Technologies</h2>
        <div class="skills-grid">
            <div class="skill-category fade-in">
                <h3>🤖 AI/ML Technologies</h3>
                <div class="skill-list">
                    <div class="skill-item">LLaMA 3.3</div>
                    <div class="skill-item">Groq API</div>
                    <div class="skill-item">OpenAI GPT</div>
                    <div class="skill-item">LangChain</div>
                    <div class="skill-item">Generative AI</div>
                    <div class="skill-item">NLP</div>
                    <div class="skill-item">Machine Learning</div>
                    <div class="skill-item">Deep Learning</div>
                    <div class="skill-item">TensorFlow</div>
                    <div class="skill-item">PyTorch</div>
                    <div class="skill-item">Hugging Face</div>
                </div>
            </div>

            <div class="skill-category fade-in">
                <h3>💻 Programming Languages</h3>
                <div class="skill-list">
                    <div class="skill-item">Python</div>
                    <div class="skill-item">JavaScript</div>
                    <div class="skill-item">SQL</div>
                    <div class="skill-item">HTML/CSS</div>
                    <div class="skill-item">C++</div>
                </div>
            </div>

            <div class="skill-category fade-in">
                <h3>🔧 Frameworks & Tools</h3>
                <div class="skill-list">
                    <div class="skill-item">Streamlit</div>
                    <div class="skill-item">FastAPI</div>
                    <div class="skill-item">Flask</div>
                    <div class="skill-item">Django</div>
                    <div class="skill-item">ReportLab</div>
                    <div class="skill-item">Pandas</div>
                    <div class="skill-item">NumPy</div>
                    <div class="skill-item">Scikit-learn</div>
                    <div class="skill-item">Matplotlib</div>
                    <div class="skill-item">Seaborn</div>
                </div>
            </div>

            <div class="skill-category fade-in">
                <h3>☁️ Cloud & Deployment</h3>
                <div class="skill-list">
                    <div class="skill-item">Streamlit Cloud</div>
                    <div class="skill-item">Hugging Face Spaces</div>
                    <div class="skill-item">Git</div>
                    <div class="skill-item">GitHub</div>
                    <div class="skill-item">Docker</div>
                    <div class="skill-item">REST APIs</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <!--
        Email delivery setup

        To have form submissions delivered directly to your email automatically, you can use EmailJS (no server required):

        1. Create an account at https://www.emailjs.com and add an email service (e.g., Gmail, SMTP).
        2. Create an email template and note the SERVICE ID and TEMPLATE ID.
        3. In the script near the bottom of this file, replace the placeholders:
            - EMAILJS_SERVICE_ID -> your service id (e.g. 'service_xxx')
            - EMAILJS_TEMPLATE_ID -> your template id (e.g. 'template_xxx')
            - EMAILJS_PUBLIC_KEY -> your EmailJS public key (user id / public key)

        The form will attempt to use EmailJS automatically when those values are set. If not configured,
        it falls back to opening the visitor's email client with a prefilled mailto: to shivanshp983@gmail.com.

        Alternative (no-code): Use Formspree or Netlify Forms. These services provide a form endpoint you can
        point the form action to and they forward submissions to your email.
    -->
    <section id="contact">
        <div class="particles" id="particles-contact"></div>
        <h2 class="fade-in">📬 Let's Connect</h2>
        <p class="fade-in">🚀 Have a project, idea, or just want to say hi? Let's create something amazing together!</p>
        <form class="contact-form fade-in" id="contact-form" method="POST" action="https://formsubmit.co/shivanshp983@gmail.com">
            <input type="hidden" name="_subject" value="Portfolio Contact">
            <input type="hidden" name="_captcha" value="false">
            <input type="hidden" name="_template" value="table">
            <div class="form-group">
                <input type="text" name="name" placeholder="Your Name" required>
            </div>
            <div class="form-group">
                <input type="email" name="email" placeholder="Your Email" required>
            </div>
            <div class="form-group">
                <textarea name="message" placeholder="Your Message" required></textarea>
            </div>
            <button type="submit" class="submit-btn">Send Message</button>
        </form>
    </section>

    <!-- Footer -->
    <footer>
        <div class="social-icons">
            <a href="https://www.linkedin.com/in/shivansh-narayan-pandey" target="_blank" title="LinkedIn">
                <i class="fab fa-linkedin"></i>
            </a>
            <a href="mailto:shivanshp983@gmail.com" title="Email">
                <i class="fas fa-envelope"></i>
            </a>
            <a href="https://huggingface.co/Shiv22419" target="_blank" title="Hugging Face">
                <i class="fas fa-face-smile"></i>
            </a>
        </div>
        <p>Crafted with 💻 & ☕ by Shivansh Narayan Pandey | © 2025 All Rights Reserved</p>
    </footer>

    <!-- Back to Top Button -->
    <div id="back-to-top">
        <i class="fas fa-arrow-up"></i>
    </div>

    <!-- Modal -->
    <div class="modal-overlay" id="modal-overlay"></div>
    <div class="modal" id="success-modal">
        <h3>🎉 Message Sent Successfully!</h3>
        <p>Thank you for reaching out. I'll get back to you soon!</p>
    </div>

    <script>
        // Scroll Progress Bar
        window.addEventListener('scroll', () => {
            const scrollTop = window.pageYOffset;
            const docHeight = document.documentElement.scrollHeight - window.innerHeight;
            const scrollPercent = (scrollTop / docHeight) * 100;
            document.getElementById('scroll-progress').style.width = scrollPercent + '%';
        });

        // Header scroll effect
        const header = document.getElementById('header');
        window.addEventListener('scroll', () => {
            if (window.scrollY > 50) {
                header.classList.add('scrolled');
            } else {
                header.classList.remove('scrolled');
            }
        });

        // Fade-in on scroll
        const fadeElements = document.querySelectorAll('.fade-in');
        const observerOptions = {
            threshold: 0.2,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                }
            });
        }, observerOptions);

        fadeElements.forEach(el => observer.observe(el));

        // Timeline items animation
        const timelineItems = document.querySelectorAll('.timeline-item');
        timelineItems.forEach(item => observer.observe(item));

        // Cursor trail effect
        let trails = [];
        document.addEventListener('mousemove', (e) => {
            const trail = document.createElement('div');
            trail.className = 'cursor-trail';
            trail.style.left = e.clientX + 'px';
            trail.style.top = e.clientY + 'px';
            document.body.appendChild(trail);
            trails.push(trail);

            setTimeout(() => {
                trail.remove();
                trails = trails.filter(t => t !== trail);
            }, 800);

            if (trails.length > 20) {
                trails[0].remove();
                trails.shift();
            }
        });

        // Generate particles
        function createParticles(containerId, count) {
            const container = document.getElementById(containerId);
            if (!container) return;
            
            for (let i = 0; i < count; i++) {
                const particle = document.createElement('div');
                particle.className = 'particle';
                particle.style.left = Math.random() * 100 + '%';
                particle.style.animationDelay = Math.random() * 15 + 's';
                particle.style.animationDuration = (Math.random() * 10 + 10) + 's';
                container.appendChild(particle);
            }
        }

        createParticles('particles-about', 30);
        createParticles('particles-role', 25);
        createParticles('particles-edu', 25);
        createParticles('particles-projects', 30);
        createParticles('particles-skills', 25);
        createParticles('particles-contact', 20);

        // Back to top button
        const backToTop = document.getElementById('back-to-top');
        window.addEventListener('scroll', () => {
            if (window.scrollY > 500) {
                backToTop.classList.add('show');
            } else {
                backToTop.classList.remove('show');
            }
        });

        backToTop.addEventListener('click', () => {
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });

        // Smooth scroll for nav links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Contact form submission
        const contactForm = document.getElementById('contact-form');
        const modal = document.getElementById('success-modal');
        const modalOverlay = document.getElementById('modal-overlay');

        // Contact form submission using FormSubmit (pure HTML/CSS/JS)
        // The form posts via AJAX to FormSubmit's endpoint. If that fails, we fall back to mailto.
        contactForm.addEventListener('submit', async (e) => {
            e.preventDefault();

            // Basic client-side validation
            const requiredFields = ['name', 'email', 'message'];
            const missing = [];
            const data = {};

            requiredFields.forEach((field) => {
                const el = contactForm.querySelector(`[name="${field}"]`);
                const val = el ? el.value.trim() : '';
                data[field] = val;
                if (!val) missing.push(field);
            });

            // Simple email format check
            const emailEl = contactForm.querySelector('[name="email"]');
            if (data.email && !/^\S+@\S+\.\S+$/.test(data.email)) {
                alert('Please enter a valid email address.');
                return;
            }

            if (missing.length > 0) {
                alert('Please fill the following fields: ' + missing.join(', '));
                return;
            }

            // Prepare FormData (includes hidden fields present in the form)
            const fd = new FormData(contactForm);

            try {
                const res = await fetch('https://formsubmit.co/ajax/d49b87e35145f121a7d958d22bb11cb5', {
                    method: 'POST',
                    body: fd,
                    headers: { 'Accept': 'application/json' }
                });

                const json = await res.json();
                if (json.success) {
                    // show modal
                    modal.classList.add('show');
                    modalOverlay.classList.add('show');
                    contactForm.reset();
                    setTimeout(() => {
                        modal.classList.remove('show');
                        modalOverlay.classList.remove('show');
                    }, 3000);
                    return;
                } else {
                    throw new Error('FormSubmit responded with an error');
                }
            } catch (err) {
                console.error('Form submit error:', err);
                // Fallback: open user's email client
                const subject = encodeURIComponent(`Portfolio Contact from ${data.name || 'Visitor'}`);
                const body = encodeURIComponent(`Name: ${data.name}\n\nEmail: ${data.email}\n\nMessage:\n${data.message}`);
                window.location.href = `mailto:shivanshp983@gmail.com?subject=${subject}&body=${body}`;

                // Show modal and reset form
                modal.classList.add('show');
                modalOverlay.classList.add('show');
                contactForm.reset();
                setTimeout(() => {
                    modal.classList.remove('show');
                    modalOverlay.classList.remove('show');
                }, 3000);
            }
        });

        // Close modal on overlay click
        modalOverlay.addEventListener('click', () => {
            modal.classList.remove('show');
            modalOverlay.classList.remove('show');
        });

        // Add pulsing animation to skill icons
        const skillCards = document.querySelectorAll('.skill-card');
        skillCards.forEach((card, index) => {
            card.style.animationDelay = `${index * 0.1}s`;
        });

        // Project card 3D tilt effect
        const projectCards = document.querySelectorAll('.project-card');
        projectCards.forEach(card => {
            card.addEventListener('mousemove', (e) => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;
                
                const centerX = rect.width / 2;
                const centerY = rect.height / 2;
                
                const rotateX = (y - centerY) / 20;
                const rotateY = (centerX - x) / 20;
                
                card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-10px)`;
            });
            
            card.addEventListener('mouseleave', () => {
                card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0) translateY(0)';
            });
        });

        // Parallax effect for BHU image
        window.addEventListener('scroll', () => {
            const aboutSection = document.getElementById('about');
            const scrolled = window.pageYOffset;
            const rate = scrolled * 0.5;
            aboutSection.style.backgroundPositionY = rate + 'px';
        });

        console.log('%c🚀 Portfolio Loaded Successfully!', 'color: #00d4ff; font-size: 20px; font-weight: bold;');
        console.log('%cBuilt with ❤️ by Shivansh Narayan Pandey', 'color: #7129b3; font-size: 14px;');
    </script>
</body>
</html>
