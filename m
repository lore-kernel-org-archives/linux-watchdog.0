Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640851;
	b=o/FuSu6NTcZr83RxsMCh45DMTddqcsKktirIbNNoWyLOHEsHbTTrre2ws8PndItRtwve
	 6m7CbKuiUuXX9xhw8zvwEJDRUjrSLyDile/I66I8GCWaiLlBacdLItmVd2jspVk2ZCp6l
	 wxvEulvYk82r720jqIhyQ2yV3G1WnUIGlRcZk0u4R8lyD0pZlvoa4KQu3xHLt+lie3s7+
	 bys9SlFqjlLlk6ub4YxqoTGgVTkxUIgnvlvPqEUt7ZfiMMMJZwL3PnEHNNd5cwd5lhi62
	 Fxm34L3sa/PNQN6cha+mSbR0mHq6m8PcfZAflDheE3LRsJDNn2uj+dsr53xxF/atORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640851;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=F3NdrjfaAto6zBuMO34I4noB4CCXJ744ZCcBnunrPWE=;
	b=RkDkrJKtIecdO7NpKio/Vm3ZIOy/iiFHUmjfVeD8ENwXijSJEIMXjiariDya6IiTBmZv
	 Il7s3WVqej82N4TGmLVsPolCUbLflWsY4i/Fttsnx/oWbW8QGHA8SbTXszvfiGfA/tvVs
	 hK3Pe1HqUZREcrr9ae4B2GMEdwZe5Sw86waMRcupuZUcfeFsixOpyMxt3d/bGBNCpgZwO
	 bIYJp0GbRdx2TVaieqmTwRhyAnatfj5jnjBClgcbfiJyDE26OXJLkGXy0BYBkcNHtC7FB
	 Zds6qMA6rMyZCu/VUx0CDgMFHg4hDKr5bRLMRJVp2whJbrzhZFX30gwVWW/0CFpJdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=n1wZ3tod;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ECF606A32E;
	Sat, 19 Dec 2026 00:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ECF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=n1wZ3tod
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797640848; x=1797900048;
	bh=F3NdrjfaAto6zBuMO34I4noB4CCXJ744ZCcBnunrPWE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n1wZ3todA1e8INEpLAWwi+6BWVZIGqbcgxXX4A20Pk3Avm7sDKhlEqfTLGgSfSdsK
	 CBh5530M36wspydOCvaF06zgMqFcrugMjSzkj5NEhx8KcCbASt4vtUoqj8UK5Ju1N2
	 FEr8RzFoQBZsVObMKiqUjAvVK5vvyT2Vn8NLW/QqnMhFQVKjG9uQGihF07+bpc5p30
	 KEEgAZj2SLbYXUuRjTlThaUNs9a1vuodBSVTLnZOP9zjL5zkOPIgiQU9lx22Y0kg+X
	 STjT78sfMgM7lCbLq75IAF1lU2NvjmrpWZgMH0e0M9DW06GjweR7A2nB3pYEVYXkxq
	 Js8NaRsVZJTCQ==
Date: Sat, 19 Dec 2026 00:40:43 +0000
To: Haipeng Lin <jimmie.lin@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto Pad 2026 (sycamore)
Message-ID: <J4KznNfoXZqlq8TaP8EtFQe5R24p9Bop7ioXXUJ-4_U0ALppcZ7bsIZSfTkQGm-9GTGBrHKHdLB4qg5h3yyJdnsPDVCwi-8hYupDVyTBIBc=@protonmail.com>
In-Reply-To: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com> <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 12d0cedeadef667b210a1668be5bf8483239c3e6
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

On Saturday, December 19th, 2026 at 2:11 AM, Haipeng Lin <jimmie.lin@gmail.=
com> wrote:

...

> > That's an interesting way to test things. I wonder if simplefb works
> > for this (unless you have a command mode panel).
> [...]
>=20
> Thanks for the suggestion. The panel is in video mode so simplefb does
> work, but needs a non-upstreamable patch. LK reserves the framebuffer
> as an ordinary reserved-memory region that arm64 refuses to ioremap(),
> and LK halts if the DTB adds a nomap reserved-memory node overlapping
> its own. So there's a hack early-boot patch to read the range LK passes
> in /chosen (atag,videolfb-*) and mark it no-map before the linear map
> is built. All of this is of course not needed when there's a display
> driver but that will come as a later series.
>=20
> The interesting "headless" way to test probably is a remnant from my
> frustration where LK kept halting until a specific set of things were
> in the DTB and so on, so I asked a LLM work it overnight autonomously
> by booting blind and catching the device at preloader to read the LK
> logs, and flash a new boot image to keep trying.
>=20
> In hindsight, many of these quirks probably were already known, just
> not to me :-)

Yeah that's pretty typical for LK, and it tends to get even worse on
newer SoCs it seems. This SoC is not really new, so replacing LK might
be an option.

Best regards,
Roman
