let productList = [
  {
    'id': 1,
    'name': 'HUAWEI Mate 70 12GB+512GB 曜石黑',
    'img': 'imgs/ic_1.png',
    'price': 5999
  },
  {
    'id': 2,
    'name': 'HUAWEI Mate 60 12GB+512GB 雅川青',
    'img': 'imgs/ic_2.png',
    'price': 5499
  },
  {
    'id': 3,
    'name': 'HUAWEI Pura 70 Pro 12GB+512GB 雪域白',
    'img': 'imgs/ic_3.png',
    'price': 6199
  },
  {
    'id': 4,
    'name': 'HUAWEI MatePad Pro 13.2英寸2025柔光版WiFi 12GB+256GB 砚黑',
    'img': 'imgs/ic_4.png',
    'price': 5699
  },
  {
    'id': 5,
    'name': 'HUAWEI MatePad Pro 13.2英寸16GB+1TB曜金黑典藏版',
    'img': 'imgs/ic_5.png',
    'price': 11799
  },
  {
    'id': 6,
    'name': 'Matebook E Go',
    'img': 'imgs/ic_6.png',
    'price': 6288
  }
];

// 获取所选商品详细信息
const urlSearchParams = new URLSearchParams(window.location.search);
const requestedIndex = Number(urlSearchParams.get('index'));
const productIndex = Number.isInteger(requestedIndex) && requestedIndex >= 0 && requestedIndex < productList.length
  ? requestedIndex : 0;
const productDetail = productList[productIndex];
productDetail.sku = '颜色，8GB+128GB，1年质保';
let swiperStr = '<img alt="" class="showing" src="' + productDetail.img + '" />';
for (let i = 0; i < 3; i++) {
  swiperStr += '<img alt="" src="imgs/ic_' + ((productDetail.id + i) % 6 + 1) + '.png" />';
}
swiperStr += '<div id="dot">1/4</div>';
document.getElementById('swiper').innerHTML = swiperStr;
document.getElementById('price').innerHTML = '<span>¥ </span>' + productDetail.price;
document.getElementById('product-name').textContent = productDetail.name;

let currentIndex = 0;
let images = document.querySelectorAll('#swiper img');

function showNext() {
  var currentImg = document.querySelector('.showing');
  if (currentImg) {
    currentImg.classList.remove('showing');

    currentIndex += 1;
    if (currentIndex >= images.length) {
      currentIndex = 0;
    }
    var dot = document.querySelector('#dot');
    dot.innerHTML = (currentIndex + 1) + '/4';
    images[currentIndex].classList.add('showing');
  } else {
    images[0].classList.add('showing');
  }
}

setInterval(showNext, 2000);

// 调用应用端函数跳转至商品结算页面
function orderConfirm() {
  arkTSFunObj.jumpOrderConfirm(JSON.stringify(productDetail));
}
