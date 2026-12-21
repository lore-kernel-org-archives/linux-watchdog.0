Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856042;
	b=lVTIvGnxFlb7s8kFU+Q57QRMOUGnuKwuFjWiyPdyS8JN9gCxL6/eu4vpk9Hj4mTwl/p7
	 zcDmKHZ9UtaCQlSMKewuU3vH+9tNNW1F/2gIvrzakOts3wodT4oS0y+M0i6ifASUMbrnB
	 wLT0w4Mp8G7rvmvuKtA8gRSu+rw+MwgfnGGp9QvgAOaYjzleppQcrjaljHFK/8ug7NdTI
	 3u+TzPCHoAVEUHTLCzW/BlPUOyHOS/iiKBUzPJWlkMIf3SOivrWu0F8R8bBkr7i+SEBQc
	 LigLWissCqgXe4cpNOqPP6PJPO3DBG+swESDmJK18MeOp4XE+iem2Rw+MSeNaRfkPXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856042;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0fFpujH2m7iEDSi5JD2d5uIS/sXCHqoZTXVAsEAQpqU=;
	b=2pIt7Ix3rbPEVj3hRxLQq3STxkpv/31CRcc6/9GxqX0NIdmj99LnvuySINXKQ7pcvGE0
	 mMMRYh1dMqbBXA/Y4tehCEKhi6EUIgQu1bZBXJzA4EMf/YrvxZLuJrL+8hXHvupJIOuh5
	 a7cqu4keCAFVG3mGVaLtAaid+iLT2kDVUNbbz7GHvvIB0esHgA8N6nO4YYvVbQpGx9BE6
	 TJI2zI+6OiHkNnENrtLHQZj4A5EsXjBlhBSfdA8G767aXz8aqJdgf46kTvFEeLKMwk5+Y
	 Y3Qr1hpf4iONlhxP+RE47PjuGSCSkTxhDeJo1G0RYoC6cziohebHbgilBOzyQoFUuGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DdkwTR5N;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90771606A31A
	for <linux-watchdog@vger.kernel.org>; Mon, 21 Dec 2026 12:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90771606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DdkwTR5N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797856039; x=1798115239;
	bh=0fFpujH2m7iEDSi5JD2d5uIS/sXCHqoZTXVAsEAQpqU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DdkwTR5NuArEvFjPevQxQ1lbc4Erz9h8n6SXeluAlAWwSdcGtxjZMA38QVsgICUpr
	 oLesiArBSJiCHDPaq9CgrUPIy7Ce+vFjKC5/5VgiZa38VdLovHThp7XsqihM8MUow+
	 SlIAplMxpkQlkAMvotggsW1NwIsKfwo9EQ0Hn3f5zZd0T303pG1DC9uGBIK48MoPHr
	 SW80qn+n7nqQvvjsOS3zneEqdqTnrlb/99qWDLDCnSAgnwDij2rD90YQFkh9oOe+MT
	 zZCyE0XFW1DsWKjmxoLc9sxW1d6sVRKeaPloWjlFQhNlzk7ysdIyFQJUMA9TflI0Ix
	 tIS21mvooPCzg==
Date: Mon, 21 Dec 2026 12:27:13 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
Message-ID: <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
In-Reply-To: <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com> <20261126-6768-init-v1-6-abc364a2447e@protonmail.com> <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 19f7f7586368c592fa2161edf73957bc675f3a3b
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

On Monday, December 21st, 2026 at 2:11 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add support for mt6768 watchdog, which provides 12 software resets.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> This commit and the watchdog bindings should go in a separate series.
> Please split.

This commit depends on watchdog bindings. It already got applied in
Guenter's tree, so if v2 is needed I will drop it.

Best regards,
Roman
