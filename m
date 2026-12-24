Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111256;
	b=BCsk/b4G1QyzFjTUs7OYvkC1w04H0igVB5d+Cntt9zPucb83yaOAO6D0EE84E6JnAjT8
	 IQPEIek0velPcUQMFRFeFtPXrl57c7I9xIJGpr5tWOt0z05JBoH2wSvzZDjvCNXZ4yv2t
	 DKrm1CBHavqwAwCyeO90GQdRJzxvsnev6mENJQgp6JkneP8j7KfaW3wQ3UEetH+x4eMxC
	 5vvldk86GnuI+8YcKS39yIcfkKBebwjD3AoKQAZOnbwej4eOXQuIqqaVLQvZkouHIdE2r
	 O1gPupSPo3im4lKPvrG0X6emxRdQAvzFBF2TXatG8Z8+ocQ2HF2khNMZpc42kfIivbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
	b=ETqE6DL0Kzucr9bc47MNhJ0YSLNBnTWbFxTVSJHePun46Og/8muU1z25wJCTEdH9c8am
	 ukwSkqBbQh0JL+4251+kO5uM0jYMNnUH6GsO9ZK3x2MIEJ0USf30EOI0lmpuPAgZeUC3n
	 SF1gAPntWD3HBYhbtHnYOsJgagbC6iwOncE4xAqLUo3VuSfroDK7/whGBpt7ZGn8sGx3d
	 yTKl/FHwmtK9nbwxXjSwAKhGeCvp+ldRlYLKbmdai5+OevDIHB265IaAjBC/bbGwz1rRS
	 Rdc1fVMGBJffEjhlbQzPtpECj0JHlki2z34S+EvuBWUQIQ7EyI5pQKti4Z17gUSw4Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04234606A333
	for <linux-watchdog@vger.kernel.org>; Thu, 24 Dec 2026 11:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04234606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSUgAG+k
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8664d69383eso1909644a34.3
        for <linux-watchdog@vger.kernel.org>; Thu, 24 Dec 2026 03:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111255; cv=none;
        d=google.com; s=arc-20260327;
        b=Og+oBO8EwtGhNgqn5tg19mTx3bpsGm8Sm40UkAbimdKyXrGjQSSBJ6rURdRo7l+bw3
         wvCzvnMlte/Gn89HRUb+cPUv1JwW2MB+8eaHg78vd+ayl+5EnApSNZdnubA+T8WtDWg2
         TaXTOP6eOfyyzxYi1a0gQgsKeOlmtItmRzXL1X7CrqqkfrjKvtKOp3HmR8KpraLLM6w/
         5hwnnZ62aXdYzjkOHr27fZk4gdjpWs+gsoU5FsXtT8NS8HGUBVYtrv92d9If4id89032
         /uFlgsugmH0oBjlVbcBI65nxYbWJf699dotjGSVOd3pycrPF0V3f+BuPPMKISpoLfxbv
         LRxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        fh=7hCIUV/026oEfIab0QMV9uT+m2eTXmldJd4BJkzXdic=;
        b=qgwFoXcHWLOzARwP+rrbkuJMnG22qvAlashyXQ8K6RXt0kOFjvIzgZiEw+w9D74EC6
         EYUaZQL/EnD/wCSodOzIQcjaeoS/NJp8eiYRMybPOgX8dj6SzszKW5PkFIzdbMtB2NcP
         TIv5GwP3X3H6Rc7Cd/FCPu1OtiZDtlwXdeYBJ16Awp6T5GB/7SDgd16Ezdr705+pzJhU
         uyK3nYA+JQjo/JGrZympiCgZ2tDqP2cSd/XuBM6iB7tlfTCLQjeQN059UeNkgfZ8/01u
         fHez9m0o5Pi+eU2c12dKYeLcckOPM1oHGdvYuYj9IMQf+syaAxQPsl63bs/7fOmgHsTS
         bT0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111255; x=1798716055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=WSUgAG+kZHEoCREe7FfzoCy60rlZwUVlHAkRDTT40EgLYOZ2i4gCH7Y34gsLLnSDXm
         OrCOlEXuP0jlEealYchoZoysto2Vqv84qdcgkTW6v1v58PSozfo0KyhuKo2QkYVpzyGo
         Nm9xvcDOPUSWh1FULYF/8avD7Ld1bmd16vTzKXhDUYLGg9gUNFTU9MpvzwtJG/P/Ps+W
         JVMJB1g1wKiNKzrjMy35SC5eIqE5xfRuW8cc805f5SYV0ZtxWRCXtCxvX1tGMn7ZKg1Z
         uKj7U+pUP140NS3EdSkTViHa9jaa7ao5r+1j9mYJmwv6AI08XBy3x6Pt8ZMuYnhRf6HF
         mw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111255; x=1798716055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=HJF7fp06Wl0IsLORTYsEWj7xegGev+433FM0loBPP8/N1feRis4uM0voOUmOSyK8J1
         UH9rHWfyT5bbG3bgwLw9FQc0zxRTLBvnGuNmbCOQoE2chIT9XV/4g+NnB1NvmnsqfpDU
         8A53jjfvSCoaegXtP42gwUlCSifNcigR3jdp2fDbYK7xoYg3Ys0VpNnb0qG4ZkPfNjH/
         gzcPmB2aj+JfPAXSTHdxeDoIDWu/yEUT3f6HgrLgPy7aY8irMPAxCOySLgpzqIoO9pBc
         Kh3uLwEvCgklZkH9CIXK9+c48EPoTmfnXhZUEunIZLNhb6ieKWR89C6EQfLw2+EJQXNz
         kzSw==
X-Forwarded-Encrypted: i=1; AL+hErEBKgmfcHlaTDJPyBH7jhDHhtr4qKS/rtfeLh1LXLEMUwsxyhNvH4F0Ht+mzX8aIp9MOA5YPxf1wN/XXk9EKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH15HDDeML2oFpohXqyy+eVfXQ1ifEzCYaS5MiXkeExT3yACSyG
	ZovwK1PeAFg0aURR6SW6DGDZnfWZ4Ns2PjEyU337cQDb2AIrbVWNcchLgz+jHFUvsRQeQsGZghl
	gvri6uICqLzOxfQGlfXK/DDeHPAxR01Q=
X-Gm-Gg: AZFdTZct5ZqYLKZlPWtduKLlpXFgfwTa32iwTpR9yW+9HfXC8zl56giAdnLyu3LYQRl
	BrWZbJHebjBf2KLuSrhkMlytbXWtdR3jIB5OYLLsceBQKJrI3T+Il8DdMz+5liCwoLCYWSBgIsv
	w7FE1u7Sz56i+CRHpoNJRo8brDJfE5LjaBUlYEfwy7/erWzoUDGjGSCVsv/fk9pqf8GSJWboV6+
	HZg9JpHNzrLvc7ocynbcWUfVjsW7t6gvd2J5qhLu9a58d05tbuVTGRR+1Lfif15I1MC1uiNxQBx
	aL1VyFxX0Huad7/Dn5NoU3spAGc58kNNkrdVeRrb7cIRJYOF27VAKVzFlZxjWwgXP+A1901ZFLc
	KtsU7CwlSYYVatQhLHlL7j0TwUglV9F2ltcu3J8gAJOBc9Sgjf56tav43ueLnpzWtikXz9zRmNI
	ucowZXJClepzzfgQhozlrukW3f
X-Received: by 2002:a05:6808:164c:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-589a3345400mr8465557b6e.37.1798111254896; Thu, 24 Dec 2026
 03:20:54 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com> <20261223095529.953352-2-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Thu, 24 Dec 2026 19:20:43 +0800
X-Gm-Features: Aa3M54pW6aKVwwCkbC88rTf9bUIib1fhc3GSKQad7_dTLBRljciQF4VpxZocFxw
Message-ID: <CAJsYDVJGSQSTKX+nzA98CZMzuD6CPSHzOC4Ngsege-+UJ6_3og@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Ryder Lee <ryder.lee@mediatek.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi!

On Wed, Dec 23, 2026 at 5:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.
>
> Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
> fallback as deprecated.

I would consider mt7629 wdt hardware compatible with the mt6589-wdt
driver, as everything mt6589-wdt has is available on mt7629.
You just don't get to control the extra reset line without the new reset
number patch.

--=20
Regards,
Chuanhong Guo
