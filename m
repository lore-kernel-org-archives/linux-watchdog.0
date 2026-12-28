Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=HZ66v8y12BPlQ4qBI/1Cq8JPYmOyC71/Ymc6t9/o/0RIgt2cjW0m+4qUJG2PK8wNQzBc
	 DKd8gePqg9qCco3JHpM1V0ARG4Cji0A32rs+6640nVFjloGAu9ZxHrGt2v1b+IYd9pFLt
	 nAFKJYIApwhP1dV8L4K2zq1Nkx1euLIjQmIQ64c1THK6WARlNH5RNB3+rbe9Y6TyHGr2z
	 v22L/JhNDmQbpiC+UxAqqdRaGp/cwJbwzPqkupzZVBZ3gzE3BoTFFTpIzkCcRzbFrxgVS
	 vtgaJoFhrDRFWCJsldms0thfyEHQAd4QsE/M0RVfQUqRnO/QUHcgLlfJwTBY+TaiIcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=qCPrkzgYhdp55FkZ+BJltdB4wp0KupvKVlMyeA6wLFihEy8paxD+BSZAv7GYXDCTaMDO
	 9IqwwAdk4jW2sCgIjNAUFDxC0Ep8M7gcYHsfHGrauwBgCRvIstU0y0YFJW01zgDddDAPv
	 rtgDVde5+iMXEgs5uN3mUm2RUlnkSzxFoViK3M8TtjwONDwqi/ghQ7lgB5Wvva+GXJbgj
	 6MvMw6d8Pxm9TVGSBYaj6uKseQdaGmqB++6kI7352nEI8nRSM4ozVyhCUIbQ5JfIXMqUZ
	 Le1i0w/2hKASn2LhN2qx8JebfwZqX2nDUWx7v/17LTR09YFYBqoDYPnvRKmv8HllEXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD371606A683
	for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD371606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68254bbabf3so927708d50.3
        for <linux-watchdog@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=She+g5HLV79Fu0bhDaXxe6UiTLWPtAtPn0rFOWIsJH1h1vnEjECYG8LXG+kAKX6sYF
         qDimyy932/CIS8kVGLsNMxnpQ31dXpOXNCp3ZQKcOWv3i2TEDpn+wtkSvSNXfWeWz34M
         GdoGBIH6alCi5j5UURGtvNEt8wKysjseZjSZ9dcPMWBeunv6TFHStV+9sed2md6XOn4e
         wY8+plTp3683E7b/6dsy/KT/WVKNbp1UZaENQs3t9OMTIXSECDGbrjRNFFk2R7bEuGS5
         dRUGev42leee8ihCS12X5f11MK4vGcx4+ASMl8PmSqdzO9MlKLuoa1m0VVOa+I/FtoeX
         7lKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=XoWXyVKx/9QWnAZxQH+PF1x5JZexo4OUI4ECDqUOGwA=;
        b=VxY8HlgAvIYcju8LIlvdJIuovSAjbPSJBfhhb3cKKmGE/Xu19t/UMqQknceRGMnC5c
         +V9HmlMDrNF1OYHshmJfDpbbi3d8wQsqejkQ7sTrXItcqU3RmHdjDEahS5tnozjv3Cyh
         dii62l2hYB/MePBug+moDRn3Sf+am93EmWTzHhVcffJDBBYLGUlfRxsJN5bSmiPp6dbm
         mpc+Y1TYiY8RF1hzhfhfS1tnFtcQ6JbUZEFvUWN+suwvPsvlx9pAN1yKrFwRBQHIv3TR
         AYuBS3Lrd18PNTr6uZiRIBiZoJTlwYF6Ruj/oJWcjZbHUCLLJllPT/dBpTn5xDS1nmRQ
         aL0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=Sze306d8BS0n8flg2eJxh1mAWiXrTOPwjCGLPTwV5z9BTSoOl8RCn2U/Pt8NsrzAUu
         6QQy+yEy8VsKzafR7cv+/tbDE5DBAEpoULy1DR+FYJteO8X7tiyI1dxL9eQymjjGySYk
         hf9PrmuZgoGKz0D0EiPSk2E1QdWIBB+GgIyZDDUz+c24XOm+EG/61v7aomiw00vMN1qp
         ANhynORG/2MXYhJ8hOCe6e45hS+dhl7bzL5LEbNheOC1RTKYasC5GRUyOwnZEscpesuZ
         dvGPgUT9+TilzUpwEX107xojieMb5B7G9dqq91Z5tF1q7i+LbcnHPO0M99WogBzh9eKY
         aZMw==
X-Forwarded-Encrypted: i=1; AL+hErFfir0X+WwtJ6YqTjbYj2PWdcHdpYML/rR9WYOr/Fyr+Yy4LplwQ0CCshRMetZw2xT3UuWcwqWH6b0rpuUqiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsg2xstBaHjCNfL8mtnlgytb4EaOhXtmMxDHZh0jyHPFE04N36
	WFZn5nkxAq/OvSR5faYhjyklAJTC+6cRNsxFk5wrgriKuAlZCUjWiWFKOpZejldNrL4Pn1cPJSQ
	MP8+CFWPasFcCpN5eI4BFoJosm7tVhx4=
X-Gm-Gg: AZFdTZfi0oT8ireTIrnc32eDnnYTILDImIujL/By9NNVWzVSNWVzw3Y6ao2Fqwv57qR
	1Sn3j8OVYlx1C9LPnHCuITmPih2khX0QB7cMgdvBB6vJBjyOkcHN8jYAJox0basYgIeQvipKDg3
	ylD/d0uYA8JgxJDfcR5zmez4nrQLvXIa7GQadXjpuDVcy6OGEyDMEwNXOz+yOBGynjCmY4DvDD3
	VinYdlcUVIlxVtR/IgQlABwhqnUV+cx5XltD6CGn5EeHl6551EyJNQssthDDx8hdq/EYfcFbxuE
	tZWqL1omKopTXKhIMBuI9u/MiYCq9ZEVJgVzRFAMmjB6r3y1y1BGpGADbUMSoeodK9E12+34HWW
	S2yf0bssKJ/2B5qq8gK/GET7pgQgXiPoOjtRP4LfYnfih9oabESxCPoRRtGFhBJlGBzzjQiJv67
	qELzbR7m5kd4uT7/4JdihTERzWvU976MbdGfMTQXG5I31b/WOZkbBPPKqy+/RCUGfCbbOpIw4e5
	QEs/CqgNb5Uau5E0LMRd2cMMZPWoXt31wR46f5FvwIQ66V9wibiMqbxPN2ZkWjjoFu+AOAM1yxD
	KziPuOr7nL9c2XSCI/RRIE1N15PtfITEVhrup5U=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
