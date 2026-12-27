Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=VgmgvTz3l/oLBr+W7vilNYDso6kNS86a867fjd2EAshoTiyXpbjK7UkikoiQtwGwarus
	 yvZKw/KELAEoUJdqqstQJK8yUXnIFU7f4E0WMVGpF9Q2yNI9NHM5oUl01SJ0vElypRJPO
	 Wpy7GeKf6cuJ/TgwX/gp4BK8Liw/R6Ts4NphWFCKCOnZ4/CG9mxQSs1Ly6/nJadN27DjA
	 4rPQNrLofVOyypgH3qd63GCR6sEVbOtD8pJSIjCoFebYh902nDwwrfxgDFhAn2Ax1XnvW
	 Hd0wlV3swhJXikYbhCORDcgkGKTIoWVlQ+Wtz9lJjAMTkn7XtoAf1OqzWstgxpAOmVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=TmEGDpObN2FD+IrS2Pg1/SY15jLtc5feqtbBNU5hgHUNCw9tPiff6WXxsKy78GsOC2KJ
	 exWnlXK5Lo1BoKZvDywBVz6NcZezjgyeRH/VL2WRAxEWFZbeBRXJKMUrPi9xhY4UhSk3d
	 rsX1UnBneb4gtKgf4eFJG8TW/Mv8t0ZiPx00NqieAyZleM/xRoGXXFKVadKPM+Vra34Qo
	 KEM9Nr+N7v5stYtFpFAwpajG/ouY2RUtZa8cpbHYVcRcNrwuSz+/rPFgzMGgldB4XrTbC
	 f9slLK72dyWlcakV8F3/Xs/KchHBvnKRfrOPlJDFaSY1KqhlDsiFrfHYgTG5BLo40eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E875606A33A
	for <linux-watchdog@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E875606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff4679153so4083114f8f.2
        for <linux-watchdog@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=zdEzBencVy2tHEOalCbPfr/ku59iee2udHi2vM2m+YtiUDpT8YWicp9vq8uKdJ95DX
         C+PSkC9UTJjkC+beYUTwUrcyNkjZL0NWlaCWhGyOaC3g9iLNKrCyw/gXm/aSXp1P22uk
         jQHOgxzyp6TPP9Tvuc+aT9lUPA8+4ucIiVNEUyLshDsQbN7FLmabOfTmJ5kJhoChhLUJ
         tyHBIw5SNbBZb2RdDXpMtym/DIkAxApVSrdfzSFZ58Ykcjq54BbVkPf58KH5oj4Wz6v8
         dLO5UAis9v8S1QzZ5KALb7MycTpfeRtQsI/g29/g2i2Peb0DM/bFmtP1o7xsiBfjQ4kS
         ZSUw==
X-Forwarded-Encrypted: i=1; AL+hErEQ2RBH3ZeLtSJhjQ8cNtJf4ThzAAaDOy/DNvUTPFTsvoSECLypnPdAIMeG0JhTsoSDSlxL+oqcuyvto9kbjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uES6EB7H19KEFDssRQZAxn1e1ZyZSf3zEH5wx+S9DSjXsEEVYlL
	BjLqOqY3OLvAFMEhJdYXTa2K7x1hXYZfHeHw+n7ArIF358OkuigE7thYZX62Dm51cQA=
X-Gm-Gg: AZFdTZdrPm68+ZNfTKaPj1MLG/M3ptibtMQjP3v5VnCYFWp08sCflrhdxMiYOJUpV4X
	gHX/beIf0S4biI596BRJrpmp634i3lOpw7qMu//RW/EITHwtIsD6TqlRP3Nke3KZnld30Fsb1yC
	+EPfVZV2CrDEpKmc43WH0CWA6HC7UgBZRTe7xe/8MUyAtGtu29RZ9TYiWAYodxucqa9aQUXlmbs
	LFlGDEG0Sdzmw2Zw9TyRSODQVEvYbNhFt4SOrVH8HwazDyCM2IspXvzSMyXBmII/GZ6reavDGgZ
	bol3TP+YEs0Akr8uYhGfSfgfBtI8A/pbhRHOEiZeNFIRo65n0SBdIgXmv5UQGZfjkQSZ+QrXGf2
	1J17pa72azyKL8+dm4eEYJVBsb3PbHe8jNfpR8T08142j8kLnfLJldHYE5XlUinpvrx1tBicGvK
	NPAHbqor6bnDmKDuTjvf+GBjpnrutNrM63/AbbdcRN6dfGo1qcTwjh1ZnVB0E/wJHFi+U1uITua
	b7Y0Zl1yh7HfgCEu1CfnFjqEm+FhVBAf4pT82h11wESKNZzfizAyeraP9dQaJhmygFHv6puyGKx
	Frnox+CWjxBzeQPnBMLn91TOhgUk6nw0nKsf7wFLnAgklxpWO9gyg28VZbxKIA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
