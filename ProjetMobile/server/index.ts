import express = require('express');

import Avatars from '@dicebear/avatars';
import sprites from '@dicebear/avatars-avataaars-sprites';

//import http = require('http');

const hostname = '127.0.0.1';
const port = 3000;

// Create a new express application instance
const app: express.Application = express();


app.get('/', function (req, res) {
  res.send("Hello World");
});

app.get('/avatar', function (req, res) {
  let options = {

    width: 100,

    height: 100,
    
    // transparent, circle
    style: 'circle',

    // include or exclude passed options.
    mode: 'include',

    // Possible values: longHair, shortHair, eyepatch, hat, hijab, turban
    top: ['turban'],

    // in percent
    topChance: 100,

    // Possible values: black, blue, gray, heather, pastel, pink, red, white
    hatColor: ['red'],

    // Possible values: auburn, black, blonde, brown, pastel, platinum, red, gray
    hairColor: [],

    // Possible values: kurt, prescription01, prescription02, round, sunglasses, wayfarers
    accessories: [],

    // in percent
    accessoriesChance: 10,

    // Possible values: medium, light, magestic, fancy, magnum
    facialHair: ['fancy'],

    // in percent
    facialHairChance: 100,

    // Possible values: auburn, black, blonde, brown, platinum, red
    facialHairColor: [],

    // Possible values: blazer, sweater, shirt, hoodie, overall
    clothes: [],

    // Possible values: black, blue, gray, heather, pastel, pink, red, white
    clothesColor: [],

    // Possible values: close, cry, default, dizzy, roll, happy, hearts, side, squint, surprised, wink, winkWacky
    eyes: [],

    // Possible values: angry, default, flat, raised, sad, unibrow, up
    eyebrow: [],

    // Possible values: concerned, default, disbelief, eating, grimace, sad, scream, serious, smile, tongue, twinkle, vomit
    mouth: [],

    // Possible values: tanned, yellow, pale, light, brown, darkBrown, black
    skin: []

};
  let avatars = new Avatars(sprites, options as any);
  let svg = avatars.create('jcvd');

  res.send(svg);
});


app.listen(3000, function () {
  console.log(`Server running at http://${hostname}:${port}/`);
});