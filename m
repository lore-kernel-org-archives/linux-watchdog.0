Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=FlmQmJjemUJGwMccHhLWXUs6729bjXQpGZ1ZZGRTos49gm1YXUm82F36vJx8ECNu5HV1
	 kK4w1Qo62sptzPOL1I6H6SCMdB4/2D6J48W81hsX8ExTneNxCYMvkHC4UZe1YLqL/pAd5
	 LWBabIl4N0LttYACiSMf67r/OxuaKj0+4NmNtqU5i6ZiNdSHaFo/Ye2ad9srzi8WTnhF6
	 TqQ2Y8QVwtmvjiBKg/7ZquPs6ddjpvSswN547GssWbiP5E0XAYnM6gLuVudHdGEp/8ARv
	 5a7GPdFQ05Yencul72Fm2b9Xy1Q9TnINzD9LYuqrDxmkCD6mDEGGki8oFKtGySSpExQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=o5+ywevvdsrPb65kGWqIe5dVHnyaJy1n+J0mynMv7oQ8fP6Iie8U7WlqVhqCGsuSdYtc
	 XYY4PUZsjweB6Xduc3apVW/3LPeYgPfUotrQLouqt7no4tjcMKiHTbV5lCR3wdljSuW8t
	 slgapTJUs/6hbjgXAF/zMu62KJJnBNMK04ZAElUALVSbnFQSHA3p+NYgHJlBhUDVAdZgM
	 RmTA+5/mtXdrsv4i2p6IWavNgreCmsNUxQzvOs88sMZe0aA+jTuCzLJ2G/Jr5o/bq9C4T
	 h9IjLgB+R7H+AK3arq7QNXzHO3syaV3JS6o5QIw4xDqR7C0LXza8caPuQXz2exa1+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AAD606A31F
	for <linux-watchdog@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72AAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665305e9.1
        for <linux-watchdog@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=qKbXqMahovjhzLwu5LCoK6Lefb6OZqz4teUUCVKz2im4wF8vjSzDw/KCGLxlZSTxhQ
         HHoEdL7TNMzM8GKqtsjjnon8+BfGxPcxMBrq/v3wAZmvvWmgh/KGhDltv87dhBuxpFoI
         Gxp0CCPQjeulEXIn1Uz3qJJXCvzn5IEVX4+JZ0wdYJzyLKMkWMrHAcXIz06jwvm9vUa6
         3x50N9bm4I87g8x/gCFxGCpZFFvjGiIV6BTTYbD/rqtSJ6XQXTblc/Tue3w6VxjR/iYB
         d6CKgox9679m2Ssn5VZSfkPYn6kYgSjHYV0Z40WqSB2iU0ugcN2KzScmMl1A7zvbJ4yO
         i62Q==
X-Forwarded-Encrypted: i=1; AL+hErEmcM0YDiV+8Deg/NEVp5c3Q3VYYlKx1NyFk6HwAN6O59pMCcNbb7F2cecrSVkPkLEy2F3CPD45iRGAKn5yVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdIeIH74opb6tVwxRa3NiYHLvcFk3Izdq/9g1XiIHDIAQwEtgu
	1NpjvTt25ifUJ6If2wQ62QWfWde0V2+f5Ii31GNWH7SS2jxhQIzly7AjXFZ70zDPlpA=
X-Gm-Gg: AZFdTZdU3hMLxTpjcj0Ffn6IbNl+tczc5f46i0wMW4JNsSvpB5ReMBttYFRHbFkzbp0
	Tv7XMjWSeKQLNwwFhaBHKW8lGj5yNuXqg4vXc1H6Jum6pOqEzRotrM7mthQtbgtOWykI9oHjcI4
	u0gTHMYlw0+AowH4nf5gRmLB9jo6sn98SqBIWvHD8inA8z6U4AL5v2j+aKJTB9+rwWnek2+VJQX
	FLzCfZz82HVoNCO2T1YIC60/yq0oHrUnp27Vi9rJkg7tZX6GEViGNkZOAD7ExILiw6S8ffWuZl/
	U5XnIm/eabqEXt2Dd6Ej8BrycOaDLHq/hPnlQxRP86IVP0Bb5GNoLA7MNVyqhsQuiWQHK9wEZDV
	rNKQhE5i4OGoNLb/r5pQ+dO9szxGDu6RhxWcGbLoJNYJE4UePiCbxMxmziIgGNdoVz+TkgnM1+/
	KhNOo88WbA6b2iIKkS2ofxHiYxoKmHIPTy9wHaWXpDCRJuYeiglzlhMMnQ8Xht//m3wpQ7B2+ue
	FFC0/zX52Mc0J3HIp4SvPHfn7GSHuXrYO+XSzhydqSM1WDU4nlSwkqR3+lmdW8IThKOm2cCmniJ
	CwQe6XlkWHBN7od0pzGz8WpdeMBQO1K4Rly6Bhwz2Yzprg6ik3RLcwV5n7qe/A==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
