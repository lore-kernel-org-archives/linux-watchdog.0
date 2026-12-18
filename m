Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582000;
	b=blpeYTaGUGq8XGIvM2z00V1ZjmA3NAnXhZnSwO7cn7TScGl6k5A5H8cDN4jZk/tfWzZ0
	 Kr+vWvqiaq1h/WU8rCMkby1y4xUsrtycKl9H1HHxiwyVoG65f7Pq5r1N2II+AojODRCDj
	 QEsyhp08bXpk+KcuG/Al6hqe3dU3wFljYocNSrrFetDjwyKj99zMSfA/rXNbZwgXqBjSi
	 +obrKmjripfSEcA5JbIcw6+VW1oP2fp0CXHyMlaexfqRm6lWzmy+rpl4LaOVy89ass/rG
	 nAW8gFeM25SQaLHZdVNdCr4wxjZJR2JNnt7pDHhpT2klZe38IxMGfMZ1cX5cM9XW7Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582000;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4avm5vT8/b9LqKluWdmkODjvQEeL53wrk/k/9cMCSPk=;
	b=BNm2r3gxGKnx2mRl9kzRBmhg3AatSUr9cbd7rrY15s0NTkpp1zk+EBNpoXcXgOCsmvrZ
	 O4Dv/ESiW/D4YzjlZMm6uLVKM0soNPy3ivzQpSu4mtLZkUxCVA+P3fX5rGYtzmE3UddP1
	 tr9ck8Iiqvs02xDN5fV9PMZS5FQ03zaj8MfHIE1xCx2nZQzKPMPpzgdwn06z3+pdvQtt3
	 0t8eZTWx+mfs5FDUGd0invpQPcs+4nP7bOWuaT9jcGVPIYjsCAjjCrX1TYXu3ew/CP23l
	 QgYXZCib/1elqRDDEqaFGvCPZhew2eCPkfTnAP+39NY19ji8oKF9aZ6mGL3WZ/ut3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q0dWH5Vu;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E292D606A698;
	Fri, 18 Dec 2026 08:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E292D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Q0dWH5Vu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797581997; x=1797841197;
	bh=4avm5vT8/b9LqKluWdmkODjvQEeL53wrk/k/9cMCSPk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Q0dWH5VuUDx1BqVFaMAzCKQ7LA+n4Jmh1pfxid0VG5rNbJMYeB1TnwwGKFVOu+2j3
	 QekjlHbi6J7hf+uqn7/bKW8+P09XT0Y/nkXosbH9h24H6uZEayunZB93cyWPy//Q3Z
	 hfRXnrLfxNaJQ+kdxkUJ9+nwqt2zdBb27AcFkLW2uf1Tqv5Lv5CXE9sOq3uq4LW5x1
	 rHs4qIJBzoV2KLyPmuTA/T+yymPVN8b8N1CbfDT44F5+lRsnWl5VVWqxhNZb4Iw0FA
	 n/GtR6cpOJQqdPOeKRH43PzZtmx53NWL1cQmSZCHMpNk4YW+PeBzTl/JQBpRdRwyV0
	 3yAWxIGqd46mQ==
Date: Fri, 18 Dec 2026 08:19:52 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: mediatek: add MT6835 SoC
Message-ID: <16euj0M1XzkXdYNR4t6ozjX0xtlSXQLDYELFZj3JOQKjkNddw2SOk_KIL6Fd8j_kv4X_obPuDderOLUXFsmsQJS5Cle03Raaq60CdSpr4j0=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-5-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ff44c113c9b045b83529da5f3c0f8fe73bd28c54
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
>=20
> Add the initial devicetree for the MediaTek MT6835 (Dimensity 6300, also
> sold as MT8755), an octa-core SoC with six Cortex-A55 and two Cortex-A76
> cores in a single DynamIQ cluster.
>=20

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6835.dtsi
> new file mode 100644
> index 000000000000..a3e57f5e4df7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835.dtsi
> @@ -0,0 +1,426 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * MediaTek MT6835 (Dimensity 6300, also sold as MT8755) SoC.

Including every rebranding would make this comment grow over time.
Drop.

> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +#include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +/ {
> +=09compatible =3D "mediatek,mt6835";
> +=09interrupt-parent =3D <&gic>;
> +=09#address-cells =3D <2>;
> +=09#size-cells =3D <2>;
> +
> +=09cpus {
> +=09=09#address-cells =3D <1>;
> +=09=09#size-cells =3D <0>;
> +
> +=09=09cpu0: cpu@0 {
> +=09=09=09device_type =3D "cpu";
> +=09=09=09compatible =3D "arm,cortex-a55";
> +=09=09=09reg =3D <0x000>;
> +=09=09=09enable-method =3D "psci";
> +=09=09=09capacity-dmips-mhz =3D <383>;

No dynamic-power-coefficient?

> +=09=09=09cpu-idle-states =3D <&cpu_off_l &cluster_off_l>;
> +=09=09=09i-cache-size =3D <32768>;
> +=09=09=09i-cache-line-size =3D <64>;
> +=09=09=09i-cache-sets =3D <128>;
> +=09=09=09d-cache-size =3D <32768>;
> +=09=09=09d-cache-line-size =3D <64>;
> +=09=09=09d-cache-sets =3D <128>;
> +=09=09=09next-level-cache =3D <&l2_0>;
> +=09=09=09performance-domains =3D <&performance 0>;
> +=09=09=09#cooling-cells =3D <2>;
> +
> +=09=09=09l2_0: l2-cache {
> +=09=09=09=09compatible =3D "cache";
> +=09=09=09=09cache-level =3D <2>;
> +=09=09=09=09cache-size =3D <131072>;
> +=09=09=09=09cache-line-size =3D <64>;
> +=09=09=09=09cache-sets =3D <512>;
> +=09=09=09=09cache-unified;
> +=09=09=09=09next-level-cache =3D <&l3_0>;
> +=09=09=09};
> +=09=09};

...

> +=09soc {
> +=09=09compatible =3D "simple-bus";
> +=09=09#address-cells =3D <2>;
> +=09=09#size-cells =3D <2>;
> +=09=09ranges;
> +
> +=09=09/*
> +=09=09 * CPU DVFS is managed by the MCUPM firmware started by the
> +=09=09 * bootloader; its frequency tables live in this SRAM.
> +=09=09 */

Isn't this obvious?

> +=09=09performance: performance-controller@11bc10 {
> +=09=09=09compatible =3D "mediatek,cpufreq-hw";
> +=09=09=09reg =3D <0 0x0011bc10 0 0x120>, <0 0x0011bd30 0 0x120>;
> +=09=09=09#performance-domain-cells =3D <1>;
> +=09=09};

...

> +=09=09/* Broadcast timer when CPUs enter idle states with local-timer-st=
op. */

Isn't this obvious?

> +=09=09systimer: timer@1c011000 {
> +=09=09=09compatible =3D "mediatek,mt6835-timer", "mediatek,mt6765-timer"=
;
> +=09=09=09reg =3D <0 0x1c011000 0 0x1000>;
> +=09=09=09interrupts =3D <GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH 0>;
> +=09=09=09clocks =3D <&clk13m>;
> +=09=09};
> +=09};

Best regards,
Roman
