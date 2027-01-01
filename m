Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800279;
	b=yU7jaCd7dAsoS54RXG7aTtCb6uqdo4qSH+Ubdr/mQSZkmpYH+wGZJwJ9lRlvQfWoyUQz
	 ziFMk7+Om7wHvWmEEw2OS8VwRtQkvYCqSnpOR4LPy5NrVzvm2xowjB4XTK1LOHduXEgt8
	 WtpnEE85AQ7dj4qkrSOAUOV41U15kVPvGQqMdHg64mr6VUcIZwpfSRQ9CxK23+yTbojtB
	 /NWsnDiziu50quCKqmXHPN+VGXN3drDp1Oo0qvcV6KYl5j91C2RIWhsJ1MFtRtyQIDE3B
	 t62+71ZX9zlNf0TueBKSYymH9VCQWLbwUL6u481vy2mg2ALEjUd7OWXk+AK4wSP779g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800279;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pN3ZltXyabOfjA9lUCzDMQxEqHh9trhVTVBLci0Yam4=;
	b=dpvk2yXvT75f5sogIPMzyq7cN5ZTMpnKsCpJ28ekEfe+3JocpNdh77+Z0pmW/lFj3pl1
	 tpHWNnJfFJMWPGzp1vm6kEXYxNHkxDm8DBhYdnKRQHKBOg86+Le+MR3AsVa+GCHAzFK8i
	 Ge3E7CSiahoDdeSjluRTeO4J0jYqgyVASSSy3+fqL7tqN08z9NBpufJPuLhDMkDQ1RhO+
	 DkR9Doj7m55ArJlgO0tNTWqze6smXb3ymke7sPurgnE0Iwagad6rxz4gdOv0qhIOcu+lO
	 8uAx00mAiVtCrvpi4JXaByKGk2UQRk9Jxx2R8A3Xw+RCiQ2hBI31nH40wt/ppGzZ9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="cAc/Jjwc";
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6F1606A684
	for <linux-watchdog@vger.kernel.org>; Fri,  1 Jan 2027 10:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6F1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cAc/Jjwc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800277; x=1799059477;
	bh=pN3ZltXyabOfjA9lUCzDMQxEqHh9trhVTVBLci0Yam4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cAc/JjwcAa4iJsLw+jmmUvE3ox0C0DI5oVTjKF5BNn1qjrE2CfaGW4yt5wmLozZh/
	 4RHBNJo+ZTBhtQMLQuYmQuPzM4ePTfmZfhF8yalSjhJQcTtXT57tvcrlti5dWZvaC4
	 Y2jJ9uvoYu2j2RXg6KHzcXFoSBKHcHbVZICdZPvhqBQsuTiUf5cosGy0JSDihW5qHs
	 rN1fxnZ6CIC56JP6pGPY7o2ZL3UWTBufz+Hh3vOPivLTiQg3JbFNGk/os/DzXvIFfX
	 Hrs70EDIFCLhXz/6EPZU1jotOsvxG6Z9gj9NdOL2pB+K98SwBxlL4wv3U5ewvV6SXc
	 HX09h0D70o1Bg==
Date: Fri, 01 Jan 2027 10:44:28 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>, Jiri Slaby <jirislaby@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Sean Wang <sean.wang@mediatek.com>, Thomas Gleixner <tglx@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 00/10] arm64: mediatek: Initial MT6763 and Volla Phone support
Message-ID: <6hP7cxdaGqn4ueQr8los38kypwxBIhDS77Mc9NCaHtRRIf45QUQM5ddq3EMe5IVWo9aYgmnNQlY1Mtjfa-GxAbjoTDArFDxT6yTV1doDwZo=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ec6f3d1e585e1cc942fa494dd2c94bbd2707fe29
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

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Dear Maintainers,
>=20
> Please consider this series for initial support for the MediaTek MT6763,
> the Volla Phone (Yggdrasil) and the Volla Phone X (Yggdrasil X). The two
> phones use the MT6763V. Each board reserves 256 KiB for Arm Trusted
> Firmware.
>=20
> Both boards require a bootloader that passes the RAM size and fixed
> firmware reservations to Linux. The U-Boot revision in [1] imports
> these from the stock bootloader (LK) and preserves no-map. Older
> builds that supply only the RAM size can leave firmware memory
> available for allocation.

What kind of older builds?

> The SoC description includes both Cortex-A53 clusters. On the original
> Volla Phone, the first four CPUs came online with PSCI, but CPU_ON
> stalled when starting the second cluster. The stock firmware needs an
> additional cluster power-up operation. The Volla Phone X uses a different
> firmware call for this operation. Both board descriptions initially
> expose only the first cluster. Feedback on this restriction would be
> particularly welcome.

Consider using custom TF-A firmware to have proper PSCI.

> Roman Vivchar reported related PSCI limitations on MT6768 [2]. SMP
> startup worked there, but entering CPU idle caused RCU stalls and taking
> a CPU offline required an additional SiP call to power down the core.
>=20
> The first two patches register the Volla and Gigaset vendor prefixes
> used by several boards. The watchdog binding can go through the
> watchdog tree. The MT6768 fallback lets the existing driver handle
> all twelve subsystem resets on MT6763.
>=20
> I tested both device trees on hardware using an earlier build of my
> staging tree [3]. Both phones boot from eMMC with working displays,
> touchscreens and USB networking. The staging kernel uses additional
> firmware calls to bring all eight CPUs online. With the new CPU
> description on the original phone, Linux reported a separate 512 KiB
> L2 cache for each cluster. I also verified PMU overflow interrupts on
> all eight CPUs.
>=20
> On the original Volla Phone, I also tested dual-SIM operation, LTE data,
> Wi-Fi, Bluetooth audio and both front and rear cameras. Incoming GSM
> and VoLTE calls woke the phone from deep suspend, with two-way audio
> after resume. The additional firmware calls and peripheral drivers are
> outside the scope of this initial series.

It would be great if you could mention the difference between Volla
Phone and Volla Phone X. As far as I understand, the only difference
is memory type?

Best regards,
Roman
