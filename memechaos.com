<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Meme Chaos</title>
  <style>
    body {
      margin: 0;
      overflow: hidden;
      background: black;
      font-family: Comic Sans MS, Impact, Papyrus, cursive;
      color: white;
    }
    .flying-meme {
      position: absolute;
      width: 100px;
      animation: fly 10s linear infinite;
    }
    @keyframes fly {
      0% {
        transform: translateY(100vh) rotate(0deg);
      }
      100% {
        transform: translateY(-100vh) rotate(360deg);
      }
    }
    .button {
      position: absolute;
      top: 20px;
      left: 20px;
      background: red;
      color: white;
      padding: 15px;
      font-size: 20px;
      cursor: pointer;
      animation: spin 5s linear infinite;
    }
    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }
    #gif-zone {
      position: absolute;
      bottom: 10px;
      right: 10px;
    }
    .flashing-text {
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      font-size: 40px;
      animation: flash 0.5s infinite alternate;
      z-index: 100;
    }
    @keyframes flash {
      from { color: red; }
      to { color: yellow; }
    }
    #rickroll {
      position: absolute;
      top: 80%;
      left: 50%;
      transform: translateX(-50%);
      padding: 20px;
      background: purple;
      color: white;
      font-size: 24px;
      border-radius: 10px;
      cursor: pointer;
      animation: shake 1s infinite;
    }
    @keyframes shake {
      0%, 100% { transform: translateX(-50%) translateY(0); }
      50% { transform: translateX(-50%) translateY(-10px); }
    }
    .amogus {
      position: absolute;
      transition: transform 1s;
      z-index: 200;
    }
  </style>
</head>
<body>
  <button class="button" onclick="playRandomSound()">DO NOT PRESS</button>
  <div id="gif-zone"></div>
  <div class="flashing-text">💥 MEME ZONE 💥</div>
  <div id="rickroll" onclick="location.href='https://www.youtube.com/watch?v=dQw4w9WgXcQ'">RICKROLL PORTAL</div>

  <audio id="sound1" src="https://www.myinstants.com/media/sounds/vine-boom.mp3"></audio>
  <audio id="sound2" src="https://www.myinstants.com/media/sounds/bruh.mp3"></audio>
  <audio id="sound3" src="https://www.myinstants.com/media/sounds/oof_1.mp3"></audio>

  <audio id="eSound" src="https://www.myinstants.com/media/sounds/e.mp3"></audio>
  <audio id="marioTheme" src="https://vgmsite.com/soundtracks/super-mario-bros/oofjqmgn/01%20Title%20Theme.mp3"></audio>

  <script>
    const memes = [
      'https://i.imgflip.com/30b1gx.jpg',
      'https://i.kym-cdn.com/entries/icons/original/000/039/474/cover2.jpg',
      'https://i.kym-cdn.com/photos/images/newsfeed/002/384/954/f9c.jpg',
      'https://i.kym-cdn.com/photos/images/original/002/250/753/fd5.jpg',
      'https://i.kym-cdn.com/photos/images/newsfeed/002/391/862/34f.jpg'
    ];

    const sounds = [
      document.getElementById('sound1'),
      document.getElementById('sound2'),
      document.getElementById('sound3')
    ];

    function spawnFlyingMeme() {
      const meme = document.createElement('img');
      meme.src = memes[Math.floor(Math.random() * memes.length)];
      meme.className = 'flying-meme';
      meme.style.top = Math.random() * window.innerHeight + 'px';
      meme.style.left = Math.random() * window.innerWidth + 'px';
      meme.style.transform = `rotate(${Math.random() * 360}deg)`;
      document.body.appendChild(meme);

      setTimeout(() => document.body.removeChild(meme), 10000);
    }

    function playRandomSound() {
      const sound = sounds[Math.floor(Math.random() * sounds.length)];
      sound.currentTime = 0;
      sound.play();
    }

    function spawnGif() {
      const gifs = [
        'https://media.giphy.com/media/l0HlNaQ6gWfllcjDO/giphy.gif',
        'https://media.giphy.com/media/3oriO0OEd9QIDdllqo/giphy.gif',
        'https://media.giphy.com/media/13borq7Zo2kulO/giphy.gif',
        'https://media.giphy.com/media/l0MYB8Ory7Hqefo9a/giphy.gif'
      ];
      const gif = document.createElement('img');
      gif.src = gifs[Math.floor(Math.random() * gifs.length)];
      gif.style.width = '100px';
      gif.style.margin = '5px';
      document.getElementById('gif-zone').appendChild(gif);

      setTimeout(() => gif.remove(), 10000);
    }

    let amogusSize = 50;
    function spawnAmogus() {
      const amogus = document.createElement('img');
      amogus.src = 'https://i.redd.it/acpa9587wkd91.gif';
      amogus.className = 'amogus';
      amogus.style.width = amogusSize + 'px';
      amogus.style.top = Math.random() * (window.innerHeight - amogusSize) + 'px';
      amogus.style.left = Math.random() * (window.innerWidth - amogusSize) + 'px';
      document.body.appendChild(amogus);
      amogusSize += 20;
    }

    function spawnDoorbellCat() {
      const cat = document.createElement('img');
      cat.src = 'https://media.tenor.com/KvzvQUXQO3wAAAAC/doorbell-cat.gif';
      cat.style.position = 'absolute';
      cat.style.width = '400px';
      cat.style.top = Math.random() * (window.innerHeight - 400) + 'px';
      cat.style.left = Math.random() * (window.innerWidth - 400) + 'px';
      cat.style.zIndex = 300;
      document.body.appendChild(cat);
      setTimeout(() => cat.remove(), 10000);
    }

    function spawnEnderDragon() {
      const dragon = document.createElement('img');
      dragon.src = 'https://i.gifer.com/origin/9c/9c6a94b6dca2d4a60bfbefc24d0f1ed1.gif';
      dragon.style.position = 'absolute';
      dragon.style.width = '500px';
      dragon.style.top = Math.random() * (window.innerHeight - 500) + 'px';
      dragon.style.left = Math.random() * (window.innerWidth - 500) + 'px';
      dragon.style.zIndex = 400;
      document.body.appendChild(dragon);
      setTimeout(() => dragon.remove(), 15000);
    }

    setInterval(spawnFlyingMeme, 1000);
    setInterval(playRandomSound, 15000);
    setInterval(spawnGif, 5000);
    setInterval(spawnAmogus, 1000);
    setInterval(spawnDoorbellCat, 20000);
    setInterval(spawnEnderDragon, 30000);

    const eSound = document.getElementById('eSound');
    const marioTheme = document.getElementById('marioTheme');

    setInterval(() => {
      eSound.currentTime = 0;
      eSound.play();
    }, 3000);

    function playMarioWithBooms() {
      marioTheme.currentTime = 0;
      marioTheme.play();
      for (let i = 0; i < 100; i++) {
        const boom = new Audio('https://www.myinstants.com/media/sounds/vine-boom.mp3');
        setTimeout(() => boom.play(), i * 100);
      }
    }
    setInterval(playMarioWithBooms, 10000);
  </script>
</body>
</html>
