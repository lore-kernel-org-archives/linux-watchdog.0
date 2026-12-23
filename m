Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015277;
	b=iuIJIVJTG+yqMY2yzuwX/CZBQ+IC9wAu73WxAdkOn6owEE2uFJUxrQceBAyTwetFSmM5
	 5L753U2I4xkLU6urqTV8Jn+/WI2DP1vrsxT7xIGxac+UIxam+rXIVAyptjp+nJVrgVrYg
	 1LUfwQfksncN70aAcujbXZifczzOuzs2/EE2O6FaoZVaJ2HxZWcWdZ3//PkFHvdxq9opH
	 6EBDWxsbUB0qzdYBqDl2MpJvSh6YrbW7cMWYwOABfCiBsDCZNHddwrzdszlexFpX6lc9g
	 DAZ9Ux5CYvkAUmCcFEma9OlmtukSv+rq+vyWZTtOfVplrutm5DEjM2lOkMbYaI7k1NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
	b=Q5EaS8LHO3dSVYnSVePzq0w4/33nrtOYdlPNY2OW3LEiI8xB5xIpUA6CH1jk9I8FSXhL
	 y91i7gYoDGqV4fUFRCDjADYsq6KpCbi0vIKzUkr9IDVH6knQH/mJpI7QBep4fgfNDaL7W
	 rPkmNxBFrdYDXfSBGhUFwqT26h5+cR9O3Afb8EWc6/YHs5fZxarXXRzB4X6S8H5i7vdP6
	 8oZekTvjqeaiRk7jHpCsly2vlP6QjUXMKOCGiHA9qSbitdLDnknuGQcoHa9BZCGsdTbuv
	 pSDvQxGN4Ns5OxSaW4mzm0MzIqoHLIRDMAoJnTD/zOD+GneoMForxUvCzXrvw3MEPtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902D4606A333
	for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 08:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eG5yG2w3
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56076c6532dso17330731cf.0
        for <linux-watchdog@vger.kernel.org>; Wed, 23 Dec 2026 00:41:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015276; cv=none;
        d=google.com; s=arc-20260327;
        b=Yq/uwBV7P3XhvoRV9urx6E8ppW2V9labjlmOD00fENdKgjcOBPEf0IxGTsRW5S4ARY
         1b9sqf9euoItHirOgts5wKxYQ4ShaSzNcqbQUSX3E7XM1bkbfZYmhlCcMKrKi5QnpnS4
         UfNyxMnHmyfFqHK/XFfz7BfBTFyA2p7i24V2LRr4P1H15nRL3C87MB9ZKcqhqPZKsPbs
         FM3zakWb4UdvEBb1ub+WWYLykRt4E3zkQqOxcYZV/vMtq1Ay8dMWYww7wJ/T/QrroEe5
         gRy3In2whvGK9aNYnMQPBxi6YLuiggbl2IjG++6Qd1rdpBLM931y3xC+SzsF6a3RjBVm
         x5gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        fh=csKFGNxpg1H4khIll8F3r530mTue0xhbdAURqTOX0uw=;
        b=amY5SJzGOQw9hP/3/fIGVUk9RVbAnkVVSlfy3+b8TDhIr3pU1jjP4OgEw/bingpOsB
         0cEbY+4v7q0hINLc2KGKbfuyEHLvM4B1bLkmXJVj21rBDUY6oY5IDcclSy7AjI31oMY2
         /daYWwhf8YwUIO20xmBiCkiZ4Zg31bDbMScPaxfZUw+gSH5Q2SdW6/+kMNW6AMX6jOax
         Y3gkyaxcTDdUJUWlwmJfgVxdC0rMKzbEnLSfx1BUqvWhxXX5r7o8GX3zHDGhCY5463OK
         Gs0eOQP0PibI/rarcr60dFMgJbpVppi6FMiUl679wIkC9/WzZIEd9OZFaXDB+L3kbLiV
         GfTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015276; x=1798620076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=eG5yG2w3FmVhTgok4SqO7q3N/IYrsFe6oyhkOMljzh3Tim1mxHrAQQIWhvtP68bneS
         OWYmnf4MT65Jzxu5ViQtwd8JxFDAEjq1ZiQk7ndQwOjkW8xekJRhayOSWJEvIDxWdcxt
         myEyv5LieWrHGA5E6tTqGJfGiGK2ZRrSAhvYL/bCd0k31RcJ+6obSTHwGDhr9rF3cvvS
         GABb2SYWGCnhuI7feK/RW++LdWZek4BrtfokqV4LgErTZMmyUjcajWEZcX1G2CBkCLSL
         hlso5VaIl4cc1GTWQfhbE56oxP3Dh6Q8NRWsUCOpjyci1IVa6IsCP4WwzpYPz1s+0iDz
         hmbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015276; x=1798620076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=VgfLe+CyNscwjC+wTj8/TJ0yhTA16Qq6HoD5YT4JwXTNyYQQjUC0HMOLj3XH5VL2sm
         WU55/lBOwgCLxoD2mFCrtNqAHPiO4NiIVf2FxLqNvVh1wckhIEpav8IlYZbil0ctqhlT
         0fEIwRH75FxUYb8oQnEAuITue8rNRTlPdlI8OknfK7F3GM6T1OqGDKIeuFA8sKIKgDfX
         F1JoxSmmCLHVvWcZohcDTD49r+tCC6vauKNn8ei5Nly63gCpkhxPW2ykfxEhOsKKWI/l
         28P+JTsyUpiErRyYSPF8XrY9DKW4yV+rOWr6Vai7WEiZDYtXHXkgkSJDV/L8zGzcXh07
         mGlA==
X-Forwarded-Encrypted: i=1; AL+hErErCirMKNjFH8CrCK7pJaaj2aVr1G7bqA5ZP3TlYx8J/ocN4xO3xgIJRA+fJzYfAjfoE9nWdbsKJIjTi1UzeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHkrfxdFTuVWPb10zGWMs03zR4Fxrn6aUXu3zIYaADnqyoP+MQ
	G5GaKCpOKeuuj5HUds9ieelep9/tjFnkHxnhAbVeCVvb3I/JEFQsrCZJZ6pud6yjHnCvuzETksq
	nGGNKpD2BAsnMVa3qsKy+10Ebc2MbrpE=
X-Gm-Gg: AZFdTZcX35c+GOrVFWeibx3Hou4QNwLvuLLp6fAeU7a6WeoBiARpuxJNQfcWpgF606T
	3N1badBo/PQVOMDAcdBmAbT7vWewmclvBiHMSAqAt/MT6JSorgtMGRiqYEJeAJI9hauDS778ZVl
	i7Yru6Ci/7nrniTwv7/HX6PvshF5pKs+pVnPsbtCkZVXLDgbbLLfodnwhTQwUhZmk8NZF/iiB/q
	uRC7peIDseKZ7LoCrK9OzMkdN3o5AEC/94w0i9jcUPS+MlsOilsWLzJhVCsPAOye5sbrB1b8UHK
	qJCSTTz6FH+oljspcAmogRwNVWkPy2S4KzHvnhfvuX7zgPcKZJLYIF7YERZt6rQ86kF2CG6MfB0
	ToLJDot5xowM8MHZwe1Q15PiC1PUh+nvJ8QMnRBFJSTEL0sMSE7mPorfw+iwN/UxKoWLyXXrG2N
	0=
X-Received: by 2002:ac8:5f82:0:b0:55f:bbc0:7d22 with SMTP id
 d75a77b69052e-5608f525c8emr92473731cf.61.1798015276636; Wed, 23 Dec 2026
 00:41:16 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 23 Dec 2026 17:41:15 +0900
X-Gm-Features: Aa3M54r1JH_EmEgsPOatdAkkkP4K3N4fLkz9ByWqdguP8cxV2nz-xJ1YJE9eFe0
Message-ID: <CAKr_iV4Xb+yB=UP3sq_Jdut-pxSFeuT8Yf=aLuJFLJ6Zc4-FKg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryder,

On Wed, Dec 23, 2026 at 4:10=E2=80=AFPM Ryder Lee <ryder.lee@mediatek.com> =
wrote:
> @@ -68,6 +68,7 @@
>  #define DRV_NAME               "mtk-wdt"
>  #define DRV_VERSION            "1.0"
>
> +#define MT7629_TOPRGU_SW_RST_NUM       13
>  #define MT6589_TOPRGU_SW_RST_NUM       12
>  #define MT7988_TOPRGU_SW_RST_NUM       24

Please sort by model number.

> +static const struct mtk_wdt_data mt7629_data =3D {
> +       .toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
> +};

Best regards,
Akari
