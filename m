Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580648;
	b=q9ku8xYG05MTnddAe3JA+CosX1daGTDwzee2LDH0BofKpff/h33YhZWM/6n2fOpExUkE
	 e5zHZQJaqQ9eivooYtrTqXFFE81Ir+11PLv3oGCkUy49ktxLtlpi0UKPoHMbwIwqqo+gh
	 XhPO8UeG63YOl/umMLvSNjVrc/1ql90hFfaQcS10JshPG13HFwfkfrSRhy7Dm66rL/tm+
	 //+/Zb5Ykf0th0CBrbZv6a+mPrfHVKVXttIExfoxHUzkUHrIa1HoZKST1pd//tIz+351X
	 I6YtVbLUbYR/XD16Gmr+d09xMxjM9+dI8j/KqgIS2/g4HmlJ/Tgo50xh8QFXP8rYUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580648;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=;
	b=E+Gw9TU2t7L0mysVdfstIgfxbkEzRitl329OXIISpWClHDYwfCA4c+SLHh9Y5jUCQX1L
	 PrPNDjaAXqCO+QJK7wXNxQXAfdacpBGrMZZmqHsh8/aMfVHojEwpzwDvMROZyrbXrN1g9
	 pB2tj3UApLz2rOFlBr3k3Sf9lGnNvgNmQh4JVdDTTlnG8RD8PBdokK+r/iH0TB3uNPhcY
	 PXzB7Kz/WM4LMuEIjaYIhiLkxhLClrFAsEGayO5lh89CDzXvyMvmIw014omuAJKL12Our
	 G+OS0vkaAcI7wuNGc3PpGr+13ghCU/Wj5Mhxlc6uXmaIiP4yfgRxEG9CjAU1GoLe2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CSQIr8Lb;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242BF606A32D
	for <linux-watchdog@vger.kernel.org>; Fri, 18 Dec 2026 07:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=CSQIr8Lb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797580644; x=1797839844;
	bh=uvDRd15w4HyskfrpKsgNg+c3jXxjQ8ek/7P5n0uf3FQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CSQIr8LbW2eK8Diji6LOSWE3T8ACdLzftMp3omRN/e1hWI5y3mXoHAlX+mO+vpEgo
	 PBu/jZQXJNN/X40MrNUaNxiVp4denc+jkC2aQf7GBuvxSwGvagItiuspLHuFxoidFj
	 hEqJ/Mn4eDBOMP5w8r/sSsBGFlOQaC9qhEWBT8VqnE443x0qem6jy/g916cPOhNaur
	 hVp1zhByBqzqhiMwH0y3ZvvzzSYqF9v/9KGqwiBvZa/+h91OyQTBz6tJ4tjypyC1YG
	 LLr1PEPZ3Wv/K7i0hqzX18ac0AKGUIDc1XmmdnAgq5bFZzAnFBUm5CWHIZCQTlcA3+
	 GGTavehN04Jzw==
Date: Fri, 18 Dec 2026 07:57:21 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <I75kzwZMzVfSOzfp5XzKSqP-9s4mPMzqODl_KWrGAw-bv3zpdZziUF7vr6uM_e7c-37Itk3jfY0e7n2-wZORavpaXYQnAQKoxog70xy3tnc=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 4e83802816455881ed69186bff2dbf23fdd84609
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>
> Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
> a MediaTek MT6835 tablet manufactured by Lenovo under the codename
> "sycamore".
>
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
