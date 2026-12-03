Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335203;
	b=wp+COXWs4cBHOReNkEw5MmMJinajVKEVRRrFzQ5pUbB2gONPLtDTbHNXTyg1iAlx5wjK
	 Qzu3CjOADLctUxydxYlsCPp+5W40qTJLq/Y4LTo3J9edKq56HjzSpZaEdhd9ui0j4ui8A
	 SsnyFg7T5jo66LzYdLjX5D/ekNIxtE4I8SwsP/9FnvozGDhKyUng4YRJy4UdBzZIhz7HR
	 QLti4d/0nuGDXbOSjoZ58xkkKaWy2qNEE+HWjwO8rfBZcUZDAULg1pVPer+vSE9BCllBx
	 INb9YNenStEEX43hKaFeWOb3zHc3BdgX8Vu+1FocyYVs5BNHfjniPp392vf7Xf6bXaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
	b=FNlbTqm47z0OeH1feGeEoz8sTd/nX371lNFN6YsK4QEfcMEeaxSHoxHvL4+mxruqQSJq
	 zXw0DYYEBjEhtoR241GvH3K56fI81qiIKavuhOxadNuN97t1MQyM9FPafziivh5JqDsbT
	 bpltKoJ4jTMzeZPGqLGmj4bk4eSk3q/cYDOahucMHvXkfV/nuhPyluYjLre0A0VW8Q1LU
	 noKUOBOdMI6dmcK5EeNoIIECFnyllUAmprfQri5Qri7B5Nf1qOqMHKpglkT8HJJzflpuB
	 QRsgQT3I/tfTfhccpbCySES54Adj7lYoQGo4D1qnQuAb7KQEoDI7S2tULVwq1u5oZAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SO+XC/wo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BEC606A333
	for <linux-watchdog@vger.kernel.org>; Thu,  3 Dec 2026 22:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BEC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO+XC/wo
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so193404f8f.3
        for <linux-watchdog@vger.kernel.org>; Thu, 03 Dec 2026 14:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335201; cv=none;
        d=google.com; s=arc-20260327;
        b=X3wmfX2Cf+hSX/mpbUKxYp/+lPmNc1ypmK1htb4nCjtWCkrVvnafEgaC2QzBYTGfOg
         v4a2haEDxX1uZhOIGBkejpPhQWPHyRB32waFmm76OIJV84aqXu9ihY5voJ7HB6qi0GW5
         zKlPUoDFnteQVSBo/k1F026evkdxchCHmoDUK18mAHz98WiVf8KFISbBIaUoPIluKzVb
         DpTM4e64qhBu3EjpYfpzAJLwSfY8/KK8iCjEG4xRQSpy4u9JnRJcaNIXE5rQM7XbBGAY
         bKtgpqk8dBz6Ua28Q9YWhLEoRluoXsvBg8SbsnwNrWU7Y8Zq3eUPbWkioDT9+pKhSZNM
         cUAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        fh=YCFcHb+QAFuseJzpQ+NibZ3CeQjKUIefkc6CyrE8z1Q=;
        b=hOufnDPtLuW3ZMHcuHuuZYTGLE5aN/Zr+/drh3XQ6nVYGXfGqNwTPfLzGNiZJgWwzX
         D5xlnZrHsGUkmerGXTWayj49BYFYYsdW2+Nzv9elgC2j9PXr9FpSVEEWHO7Y5LXWDUiH
         t/S+oFIpzuu+ojhtSPto/QGN956aP8NSImc5LSwMx2zg8Fc/UlOaEaQ0InoidP5jqHCA
         wKf/bzrBZhygrJp/00klA+uby6eoU0EQnGuvRsA8B/wTCNiRqI0eeOeK5uYGV7mrfteD
         bQ3jWTfwd7haM8CrKft3BbrdEIp2p3SrWbtc3S37VnYmmZOzgbrxWU+AuTxPMBcD7eOh
         Q9jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335201; x=1796940001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=SO+XC/woz6FPWwQr7o0Rt5US5UU5EePawR9dViqJ7UQVyZiGIzn1NPRCK/ovK7/axa
         yueDpEu6lmbxr2AsAxPRKPrOt08J/bRe+LAFjSJWIUW0m24u9TmeH0HyXWZ7GwXP5Hkh
         oAn/OGHEvyKoDPW9LpF3fmFGzKKR61qDWgmt7hvKUNL7pksM4akxaQLIKgPXzcomzT+W
         u3nQwkE0F48QvhBpcfHFnTSCr9kZM9hf6Qsvyv3z1aQ+Y/wbWFBMrFsachC66b61sRIf
         2coM74c9dc03uu5+ecB5AKAW+reHpDAiEKR71egiCyTaaDl/l/NQfz5xatcD0xPbmeGp
         zlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335201; x=1796940001;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UstNlOx/W1JlJl4JoXj459ivpKn4yJn2o+aVnvR3fKE=;
        b=ubOLhAKRkaYkvVJ95sUjLx8jH953BXoilc5ZyXXfwVvxPfTOZmTapo8R1h2L3+1bu2
         1RXEKyEDPXDIVjeY5x+TOpRJ3AbUWgazZzA74qAzBCNANU/meab0gnBLkTfD70PMFRys
         EqvHy4eM9OUa8mUN0Mkoy/zPRRdiA/Hd3vq7XAO0g3RNtfw57d5jF1Npz7m89Mijyj8n
         Zqlalw12vRqDX7EPFPaiesqjZkNTtZuOHIduXZymDPPCrc1qoV7krFruylhWtgWJWFYC
         rlvXCaJEyGEzRnulJX8eGPUlLgQlpUahAsS+lhXRh2QNbHmAqg8HfltptjuX89ijcX2i
         jqew==
X-Forwarded-Encrypted: i=1; AL+hErG3d9UbggpQzCh+hC+pGvm/C2ABAdFaCsSFtqkizJDorJz6jV3lyWGfFGVJ5KUv6rRdkp1YeDe4rEV+c5PJ8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XgzAEOuhptFzZxmp2EE3KiFjZdM286AklzgKxCXH4ysAX9omT
	xSVYeUsd1BE2EX0D4KB5h6Ss2T/LdZQvBhG9Mvh7NwazQkW1RbsSvaCNN/Jo4fsr1z45JmNdyWq
	5GqE6iUUOhsgzyGKy/deo5/Gqi/PqvCc=
X-Gm-Gg: AZFdTZeF/MTM1QVI9/tmQs0hW7cOyznr9t/dh8DvTdO5YwXEdYn+2Ue+Z5xW/XupcC4
	EZPcrVd+rbjUz+uO5CM5H4TA7W/IcMXW7WVkhvSpSmNWpAC20rTJ7J/CMVAqzBw8BUk0QErd1yf
	V2nfJhNNq/mr4R5H7l5a4mBYiLjPwTfholJNrTijXm5WHYcCOkMhCWDIap8Qmd0ytbN7cdeTL+r
	OTYoeDrlWqBvYycdKJmDX+sQLGoo6PpNYD9Wn6aoS++wpw0UokvA08e9bwtIdwI8JO9T+/bSr+K
	lKUvnolI1ThvtnYpD7V4gxUPa/2vBxqURH3uKelcsdxvMULFBaQKh/3hgw4Qr9Z8EjIvXeRZ6NT
	EMFFEHUntUOn0auZ2bHaxhcL4KYDtezBRVhpOl2u9CUC3sVXIFJz+PB1qXvNkG+u4A8fw5rylWk
	6Cs1PsNfba66H9CH2Cyy5R3uhtwZBdU5tFpY3qAZegA31yrwZaYcVO2donCR/H
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr321856f8f.51.1796335200934; Thu, 03 Dec 2026
 14:00:00 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Thu, 3 Dec 2026 21:59:34 +0000
X-Gm-Features: Aa3M54qD_CxVvmw0AHoZdqUxi5ZLdWdL4ForZva-rvLBDRdNEIXYJknUSofH740
Message-ID: <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>, Guenter Roeck <linux@roeck-us.net>, 
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmail.=
com> wrote:
>
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Hi all,
>
> On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> located in the CPG/MSSR SYS block rather than the watchdog register space=
.
> This series exposes those registers through the CPG/MSSR syscon and updat=
es
> the watchdog driver and device trees to use that interface.
>
> Normal start and stop operations use the syscon regmap. Since the watchdo=
g
> restart handler runs in atomic context, the series also adds a lockless C=
PG
> helper for restarting the counter. Existing device trees using the separa=
te
> WDTDCR register region remain supported.
>
> The device trees for R9A09G077 and R9A09G087 are updated to identify each
> watchdog's WDTDCR through a `renesas,sysc` phandle.
>
Gentle ping.

Cheers,
Prabhakar

> v8->v9:
> - Rebased on -next due to devm_kzalloc_obj change
> - Added RB tag from Guenter for patch #2
> - Dropped WDT driver patches as they are now queued in WDT branch
>
> v7->v8:
> - Dropped patch "watchdog: rzv2h: Drop enabling clocks in the
>   restart handler" addressing Sashiko's comments
>
> v6->v7:
> - Added a new patch to introduce rzt2h_cpg_wdtdcr_count_start() function
> - Added new patch to drop pm_runtime_resume_and_get() &
>   pm_runtime_put_sync() calls while accessing the WDTDCR register.
> - Dropped propagating WDTDCR access errors.
> - Dropped converting WDTDCR handling to regmap as this would require
>   resource address comparison to get WDT index to call
>   rzt2h_cpg_wdtdcr_count_start().
> - Made use of rzt2h_cpg_wdtdcr_count_start() in restart handler
> - Added if regmap is available, use it for WDTDCR access
> - Updated commit message
>
> v5->v6:
> - Used pm_runtime_put_sync() in rzv2h_wdt_stop() function.
> - rebased on top of next-20260922
>
> v4->v5:
> - patch #1 is new addressing Sashiko's comments to avoid potential deadlo=
ck
> - patch #4 is new addressing Sashiko's comments
> - Dropped checking rzt2h_wdt_wdtdcr_count_start() return value in
>   restart path.
> - Handled the regmap locking in the driver and introduced nolock
>   version to be used in the restart path.
> - Added review-by tag.
>
> [0] https://lore.kernel.org/all/20260817192540.423994-1-prabhakar.mahadev=
-lad.rj@bp.renesas.com/
> [1] https://lore.kernel.org/all/20260814191415.2110732-1-prabhakar.mahade=
v-lad.rj@bp.renesas.com/
>
> Cheers,
> Prabhakar
>
> Lad Prabhakar (4):
>   clk: renesas: r9a09g077: Add helper to start WDTDCR counter
>   watchdog: rzv2h_wdt: Add syscon based WDTDCR access
>   arm64: dts: renesas: r9a09g077: Use CPG/MSSR syscon for WDTDCR access
>   arm64: dts: renesas: r9a09g087: Use CPG/MSSR syscon for WDTDCR access
>
>  arch/arm64/boot/dts/renesas/r9a09g077.dtsi | 24 +++----
>  arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 24 +++----
>  drivers/clk/renesas/r9a09g077-cpg.c        | 35 ++++++++--
>  drivers/watchdog/rzv2h_wdt.c               | 77 ++++++++++++++++++++--
>  include/linux/clk/renesas.h                |  6 ++
>  5 files changed, 130 insertions(+), 36 deletions(-)
>
> --
> 2.56.1
>
