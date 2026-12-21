Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855120;
	b=NhOpR4TsXlKPp4/Lr4sjJ4bepCuuH54AcYpG5V+5aW670AvZNysYb5z5FoYEMJTbkpnJ
	 A1QMrinV0zP2hlPLPEKzPm4aHjoU5cWBNyd4P/syh4OieV+zs9d4OBQL/vPYGJN2SuqUv
	 Fovky5TOJuj4tsidKQH55Zs0XGkQCko0vEkGVFDiQ2gXqdZSTNF2+99+CeQQddD7zBbMl
	 BrQ+ruZGmA+nQ5EARuKyE1NzBgpIeu2TCZF9FUJ5+afOBioFIWCySv5Q9QzbyYYQUhdMz
	 fTE/bGr7P6Mvp1+u7p/n1+BKFCdKr7esSLW7Jw6BKxQhrkRxlPP9Uzsf4GK4hSZkGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855120;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QJlrKk2VlTw8Ua+HTK8+hbaW35AzF0MRs9QfCEJSIHU=;
	b=OqZfTiHZiOWQBevzIkTPc+LpFGXbi7vKynPQTQAp3zFuP55J/oAPVk73dmaYj41G1/+i
	 g/03pURdJulr6prXnb+SNfRre9SCcbQP0FbaH5baSxg7+j8zPLaAbN/aHWwTGC4BpO8UG
	 Cbx8EMXZD/ggMndnx98zlmSHap5VXqtyYT3yc0YVkI58YHTAVWcRPTOA5iWJBBwVsPA8G
	 wHJSHPRRCyqtNT1lVK4n5ctU7FQKSazeH/wpGR02fHuIVpT3CzRh8zSK4T3QyVP92/ODH
	 QqGqnV1RFchbyKeHvwHTmjFqnjMFOgFHf8C8IbWXxmQbHBDOTN5+EVVvry6ATMeAbIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aLivRbA8;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB05606A339;
	Mon, 21 Dec 2026 12:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB05606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aLivRbA8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855118;
	bh=d56POGOIf2eMr3qrGRXmLYbGvD7Py2P7fQvrTI6kRVU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aLivRbA87f7ahJl0X59ZtHVPr2d0M7JiQX6Fb+HFJHRQN1FUStp/J4N+tUjlM2ot5
	 ADMGTduPQt6kW57UhtC7po93FpZLPDDuQEt5XwAYGlk7DzwR7tqOMqz9MPZmQ0RvMk
	 D3t4QCUmivpyoyoK7Td2nn4gcxDN0f9Pmteau0zapX/Uo5AYumX5PC1iWLtFsT2TbI
	 fIae0vEXIFp7BuRh0e6GVcagEqaE9/jkC1KJftBDO6KG+d/7j/NMZqTCywfbX/PXvi
	 LoL+viF0BA/vqjS/ILzALf8gx3Dr+3UaPG6B1hMnZ2AkYNMRXcPVONrmSgJ5uhBWnw
	 FmF/svDZFNujA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 44E7E17E1277;
	Mon, 21 Dec 2026 13:11:57 +0100 (CET)
Message-ID: <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
Date: Mon, 21 Dec 2026 13:11:57 +0100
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
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
To: rva333@protonmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
> Redmi Note 9 smartphone (codenamed "merlin").
> 
> The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
> cores, typically paired with LPDDR4X memory and found in low to mid range
> phones.
> 
> This series requires custom TF-A and U-Boot forks, because the device
> shipped with broken PSCI implementation and bootloader that pollutes dtb.
> TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
> U-Boot: https://github.com/mt6768-mainline/u-boot

Define broken?

Is it as broken as literally all MediaTek SoCs from that era?

There must be a way to get this booted with the stock bootloader... perhaps
remove the PSCI support from the DT for now, so that you can upstream it at
least with basic serial?

Also, how much does the bootloader pollute the devicetree?

Cheers,
Angelo

> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
> Roman Vivchar (8):
>        dt-bindings: arm: mediatek: add mt6768
>        dt-bindings: serial: mediatek,uart: add mt6768
>        dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
>        dt-bindings: timer: mediatek,timer: add mt6768
>        dt-bindings: interrupt-controller: mediatek,mt6577-sysirq: add mt6768
>        watchdog: mediatek: add mt6768
>        arm64: dts: mediatek: add initial mt6768 support
>        arm64: dts: mediatek: mt6768: add Xiaomi Redmi Note 9 support
> 
>   .../devicetree/bindings/arm/mediatek.yaml          |   4 +
>   .../mediatek,mt6577-sysirq.yaml                    |   1 +
>   .../devicetree/bindings/serial/mediatek,uart.yaml  |   1 +
>   .../devicetree/bindings/timer/mediatek,timer.yaml  |   1 +
>   .../bindings/watchdog/mediatek,mtk-wdt.yaml        |   1 +
>   arch/arm64/boot/dts/mediatek/Makefile              |   1 +
>   .../boot/dts/mediatek/mt6768-xiaomi-merlin.dts     |  42 +++
>   arch/arm64/boot/dts/mediatek/mt6768.dtsi           | 418 +++++++++++++++++++++
>   drivers/watchdog/mtk_wdt.c                         |  22 ++
>   include/dt-bindings/reset/mediatek,mt6768-wdt.h    |  19 +
>   10 files changed, 510 insertions(+)
> ---
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> change-id: 20261126-6768-init-452b4db23703
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>

