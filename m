Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582442;
	b=1dwO1H4gW5w1yG4JKdToYttmL96m8szT8pygGonas4tzkeYr2Dgh0001vnQnG49E2PBm
	 GIVzDnJ3kJIbzAvEWYULA8xM31XezfKnkI1sL0R+2mddSU7O4sLFQsZq2lwo/WV2MFB9V
	 XKaNOr1bFsN4lfs4CtMLJQJGTXb1uJGFvbAK4EcrEa4AAdi8JxtibUHbU/EXTHr1E6iXX
	 QS6XQIIhVa89ITjlmwZ+CaT+HTkLPxrKngnypWSikaMXsZ1hD6JIUUOWwRcauyWO705SS
	 4vs349z0y2shE+MFUOucUVl+YnbO5iYz6fUixXiJqjmjKfG6k9gAjXIpsZfYuF0NIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582442;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eojaNJ0VwwhILEOxdtKbjTFMQbZqqsLr67X30nYgx64=;
	b=L2X4yeO/Y9awJcBO2ZfaeCdvm2sMY4s0X35jY2DJXhQIbF+5b17rsbLH4Pc8Xg9IAdEH
	 ZBcWC1qQO7S3nBnRHtOlk7iVT7LDrkXAcW4816n60lxGoooJD1PaDu3M/w+6MKGpw3Od/
	 LTcEtsM3RbxCnsIUJW0goenj8sA06RE5rllkn9pblqo7U0clC5+JA+Xc6LNeeA1X0kDfy
	 utYfJwSuEzRDSdJccNbv0YQo9CIEja3ZTGk4UDvl6ktbxCi6pU2Yi9xbxZmkjMWGq9urC
	 Y1o76ClNMJTr5TMo8JJKHAEyRe5nDfygol+Ksul5RtQOcjFKkqv9dZcIpDi9z858T5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HLmVtJoM;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD4B606A32D;
	Fri, 18 Dec 2026 08:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HLmVtJoM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797582439; x=1797841639;
	bh=eojaNJ0VwwhILEOxdtKbjTFMQbZqqsLr67X30nYgx64=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HLmVtJoMIMG2QClGJoc4XFhbVlMgAaJDcNSjyvpMaHxt/+c2Yufk4mOzzOxsJswOc
	 6aXDbyY06T2XA/xbFlyXzTqErNLANLbWHxGXJUEqI5fkGodF8f+S6+rNg3suZXdqS4
	 oCfgFuLdLD4U7sDF9izy4sEP1AVV+k/RWof7b1ph+AN90JHk5HgkaiR0eaqy4RWTIK
	 0oIk3ZdQLL3zpPrCEdeor8yRzF29xR1FyK6XaaGtjFgBsNiLi6nqwO3Tu6DnSH7Wql
	 qeiA7XHKnS2xWCZyAMd1UsS67oEsA7kvoSqKeUfJEXnmFbGirYdoJt7oYgNqAPyMSj
	 zNrYTxJPbP/Pg==
Date: Fri, 18 Dec 2026 08:27:14 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 3/6] watchdog: mediatek: add MT6835
Message-ID: <9k136jz5WZWgJQJjqRXSYli8fUJPBhBUa8hQoGJ9Fq7VDga5jZj_3xCpCB4Whh8wBKoImKJeGfdty7FhvTtR3n46sO-gFDFvcgDneIJinzw=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-3-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 284f0a952811cc2b6a281073f10767394b66f374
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
> Add the compatible entry for the MediaTek MT6835 TOPRGU watchdog.
>
> MT6835 watchdog registers match MT6589 but the TOPRGU reset layout is
> not known from the downstream GPL release, so no match data is provided
> and no reset controller is registered.

If you're referring to the downstream kernel here, please provide a Link:
reference, since the cover letter is not included in the git history.

> The driver is needed to stop the Motorola Moto Pad (2026) from
> resetting after boot as the bootloader on this device leaves the
> watchdog running with a 31 s timeout.

Nearly every mediatek mobile bootloader does this. I don't think
it's necessary to say this in the commit message.

> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  drivers/watchdog/mtk_wdt.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
> index 1630ab65d593..0703368bb1d1 100644
> --- a/drivers/watchdog/mtk_wdt.c
> +++ b/drivers/watchdog/mtk_wdt.c
> @@ -595,6 +595,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] =3D=
 {
>  =09{ .compatible =3D "mediatek,mt6589-wdt", .data =3D &mt6589_data },
>  =09{ .compatible =3D "mediatek,mt6735-wdt", .data =3D &mt6735_data },
>  =09{ .compatible =3D "mediatek,mt6795-wdt", .data =3D &mt6795_data },
> +=09{ .compatible =3D "mediatek,mt6835-wdt" },
>  =09{ .compatible =3D "mediatek,mt7986-wdt", .data =3D &mt7986_data },
>  =09{ .compatible =3D "mediatek,mt7988-wdt", .data =3D &mt7988_data },
>  =09{ .compatible =3D "mediatek,mt8167-wdt", .data =3D &mt8167_data },
>

The change looks fine to me though.

Best regards,
Roman
