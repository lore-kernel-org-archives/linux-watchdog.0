Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154389;
	b=WKPuAACNP2EEozI4Jd1Nb9iRm4VIPspnvArtl/2j1C/0kqjItXdHzAfNKhlUMvAndA29
	 rg0r43ZIolGuzvk+hGN0dymmyUh7gihxOc6HrinlWbKioKV1A2tILSeQVOPIxlkk4Kr+F
	 WNAJzrPFV7hn7JQZOQ8wwifaV4c5Xqo5oeAek8/jiTTfkStfwPHMNFg2MsSdwbp3Yv3D0
	 leSyOX3V6k8tuHASalbe1N7CawogAKJ1erbrGg78whKk+u70rParjHlHWY44fmyJXfS2E
	 r/WaHGAL1PhJsZeEg2LyUZQ0dXASv84gO0NgiRb1luF3bmCRIOW7Kg772CVnvMmd4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154389;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ypBHclUMru8wiXJ79DMer/m8nJZ+LBu+b82GjL3WCfY=;
	b=LNE4MJkyBNtTwqikTAFGb1v86r3210PpskRPoJj4coA8qn4XLv4us7K8oodCmpaSkIio
	 90Qu2sbx5IX6QBO7CxfAAsWrgF7SjhKnMOYz3kCzllzwNZjv1mxB2pZGkcB3fhgHh+dcN
	 EVr6dq3eNpGMANqKgRV+fpVkO0TeLL/DWB+LTMC2DXTw/X2Lfo1r85dpWT2PLIuZdowAy
	 c5N4G6BfW3/c6KEs7XvhbEshqvy5X4za0Y8q+VJua3wHF9in8wEfaGBaGBdgHJvqI72dV
	 Jr4wibhp8LKSDG01w3FV7K1lW22adsBmf061UUGBQlWGM5l1Zpww7Xfw1t34LfYMTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Bf3g04qB;
	arc=none smtp.remote-ip=106.10.242.37
Received: from sonic303-20.consmr.mail.sg3.yahoo.com (sonic303-20.consmr.mail.sg3.yahoo.com [106.10.242.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11040606A685
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 09:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11040606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Bf3g04qB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154387; bh=ypBHclUMru8wiXJ79DMer/m8nJZ+LBu+b82GjL3WCfY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=Bf3g04qBSkSyGPnmXy+WfxjUK3lEicDqlzCrj91XUtra/P6VJDRMw/6g0SpdqBItWL41JIUuDlS
 jYvVBGfzgOA5ii8FYXB3BaQcZpK971h8kFPx0Ip9exChvjbESKuxDdO8HjoCcGl/e1ZRpOhUTG/g6
 sqH3CvOxubkJ/s8B3uwNFXBLaRSzOiRoytylCiAxUiCgCZEWzEUSaW96Q24+gShj9MLpcaR3cl9jj
 +ZvyjwyYiD7F8mJWT/XzSwVt5dIAN9y7yGz8F0jTOSR1dHR6lz4VErvWiIYKQyqXl+UYWcDSr/c/S
 JkhIKfSnzI/YTTJKtb3VsktKHeSP3RUUu/WA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154387; bh=EM7Pjm/E6OLj8KRHNPSB4ihWctvcPK1HukiuXmjh6wy=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=WPNy74ZPcmB+U1whbwrb4EkWp6D
 lUUwC/9YMQ096Dmn19+YMOn5Et9rEiGht5YFdahyPEPxo3nBhRb+bKn9W8h/0o1+dri+p9iYm9j3d
 T3DgkseAgREops/RAzMoVyvZ3f9im49eHdW9f3Aw9cDfIL+pCzBWUuP4ZVNOK8LLYWLGrRfzzfSOu
 78AkwBNiPbzRmWhnR5pyXnfKrkYUAEgvfORL8nk09VuWvujiOMv3xMMUVkrddmju9b1g8tlRS+K8d
 CtsO6iv6djQFb552ebUE/CorW/KLf7+ZMOUv/cIvHE0khnlIEJ8P4kcB7Puwl+tvCrcbPYNirmd+U
 RMA9qpw==
X-YMail-OSG: .bVaiNUVM1mFR4C8DgZkTbjZuKuhvQh7O6p70UyaPSmn8WYe0bc5zBXn3WizuoF
 XGTUUOAP4EwoNexCWIRPD0ArYIBICbKRzOZCEZvZnHj5Ee0scDv4jfJlpdY2ymEiHs_wCl.wAYk8
 Dec5Z86C2MJDrOUTKhQcQEFGyuAvUqhtuQB0wyHwyFBEm0zYRsCb1KNtgTT7LlErG744I6_SAhyz
 xMXVKZmxrEI8oj50o8wYXX2kSJuNDs.lkyFv.PKKXPP7VoJipJonsjEebxV_VEe8YDKNtLozNq3x
 G88C64.Gp3U3AimdfEKHL0aBzVNHax8ln9EdreVzxvh.0VaFMEHK0DDZfkPKMyNKklm.rc4FgLzN
 K7EdgNMicgkVw03oSSYkSOd67lmYs.vw.ca1Td.AFAhhCMBk1lg.CUCCSDIOXIe2bycTMdVE31cq
 7mLJ3yQTJqRRXM6bn1OCwdxYqmqYrHclac8U8hoAHQkKlQ.DxiWrIaOztNR6a2y3418QDb2CQhie
 IbMseR0vSOdbeH4xO89OcjNCxVXU9Mscz328jHEdiQIo8ekRf.Kvhm6Nyoq4wI7WHh0dpeARTqdl
 w.l3Xp9xCLwtMLA1K2BUAIfOfhr0QfNDGzdkSa9gG579T.YXJ4RLzKyMU5cn5CpRmgdC5yPxL5aZ
 zfEc_CgF0WaFAtpvOlLqSudBu7G5rhfMKFPsis9qleG.pt5F2VwH7L3r_wtcklqUDI7Wqk2NC7V0
 yJN819TjxLvqYTybONSS3gnnqOXFr1uzpSRDLNEGejA1pPIReE5m.dyyy3TwttiwQS9eLR9Q3DJq
 SiEFrsWAKo0HDZ6BZ4hjHTtMfJtzg0zWPlibl8KSfIw2cQwbh9gvpExNL_OgZYtEX0QpfFmSXFPL
 YAxDdZPDD_ehF..R0OfKPq1TZYjG2dpDrtFYKCYCLFE60hPIOqAMeAothj.Nro7OgfXC0cN1at1M
 h2Yppnov4PVhSZ.u0oB2j.KT9ZZLkQvEOJ79ojkFCCK0gs.fqjJjoCNqjEX0v0AbFi3WKZQ2oeal
 lKAx_tXu1OzCcSiG286YGXZ3tCRKwgpLAUl1qwV_BtloPp1gyObQF020oC2Dz2dh0zBBPahlZuvH
 gKiRE7ezI10Zkyb5WFGGtkwYRVtizhiImi6XKks5NjYvA.Bui01Wkvx0rMQgXiDiEBAetXvTZ52C
 7hDgj1WubH9JAGnXInnydprO678jxi.2YvuILHNCjTTxqSBCsOy9J1PaeP7jvIyu_t97SKGdvzLu
 AEMH6gyqNF5v1d4iIwb_eodw8uSN9QxXMGMUf.DQ1jEG82a7_doaU3BgAE_lE3uYM2EwxeD0XxcO
 3CajNvmXVxqurIbVyBmowCV27OwFkTDoK7s1iLNbsEZj3IXVneji7RMXSKVkx.OVXe7Ev9I.NcsX
 x_fHy8SKpwTcwLs2jnG0D6QlzE5GHuHWMzf2k_4bcHD4ig1qtC16Gql5w.VExcHLSia8iOv1bMtu
 AzgMwVQoJAh6vaGPbugM0vFi7XSkfI3Mrrv0VyPc0n.lGwmEcIbx7GO66dYxESQ0UXreHFa6zlg9
 e3D_YsNR.fLOmFptxe6XcX5zT_loiN_dF_mnhMp3j4mMrLfEiO95PLB6fCHzKvbgr27NvX.LLOGo
 2DBk4t5lyhY4SEXpxvVGWImY_2dNnCnrU8aOgXEmWYv1p6vid3GUGYy5WwG9h7DQt4JC6B3._7kQ
 5usMyLK2kntE1FiDvEjNCRyz25Hdl7lpUaGZtpadVwp9o5DO5ZhxrNKjzvBHF2BdRSazxN_CFnar
 oxPkxqpz_GSDmSTQPv1P44suCnDzbCCoacVvyPlkqS0cROeuhP4gGnbf8wXN6xkrxc7kfsb9Ioea
 c3mhBA3iDcrs5deVCwAkmRLwUJc7.qfiw25CShDzC.NQgQKp_xD4nsEUUE7keup7JdMb5Mba8ogb
 qNPdKBjxftAvrkvHF_BQpEBWX6D7Zr8OSXOsD9wl8pHkacwpiUrJ3I1mW7Vg_GaqATLFvUNYuNau
 AU19s.bty8RG0ZBhd.FDd7QCN9oB.6qkV5ieFMU3v6ZCVPDgEg7R7pyt43Q00GIurzwFdJIoHy7t
 Et0A_em8QM6_fbNu8zslzrd2vyjVKy45v62aKEChKJ7vaswirZ5T9_7DfrTlvw8Ch0hlIjRk5hXj
 y7mqJRxu3H4p_TzoDIvBO_fKhpahcdU5nmzW5cVQ7sKEgKSp_6qq5PGGxnVo4LKMSMcnTvWU4vug
 JPvQ_R_Jy5Og_cXWtSAjD5nN5fq68dNoD8E8TOZTPlXzp.gNA8LcCe1o9bAPk
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 35fdf977-9fe9-4675-baa3-3f58fd7b001a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 09:33:07 +0000
Received: by hermes--production-sg3-5ff9d6888d-jg6lb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8f35185d2881a39eb3cfccb160d08896;
          Sun, 13 Dec 2026 09:33:02 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: mediatek,mtk-wdt: Add MT6983
Date: Sun, 13 Dec 2026 15:02:57 +0530
Message-ID: <20261213093259.1123480-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <Ik3IdzcaKnmvcVPqOVWeAOv1s43Go6ayufUgTAe8mkjv_06-OsnETQ6gOeqJ8-UzhjNIUSke1XznZnOmJ8hFNRjbgC1hW36kDEjkIWTVkjs=@protonmail.com>
References: <20261213-aries-wdt-v1-1-de94f8a6eba0@yahoo.com> <Ik3IdzcaKnmvcVPqOVWeAOv1s43Go6ayufUgTAe8mkjv_06-OsnETQ6gOeqJ8-UzhjNIUSke1XznZnOmJ8hFNRjbgC1hW36kDEjkIWTVkjs=@protonmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Roman,

On Sun, Dec 13, 2026 at 08:52 UTC, Roman Vivchar wrote:
> It's almost certainly not compatible with mt6589. Does mt6983 happen
> to share exactly the same reset bits? If no, either add reset support
> or at the very least make it a standalone compatible.

You're right, I don't know that it does. I took the mt6589 fallback
from the vendor device tree, which uses it too, but I have no
documentation of the MT6983 TOPRGU reset bits, and nothing on this
board uses them.

I'll make it a standalone compatible in v2, as was done for MT6895,
with the matching entry in mtk_wdt.c without reset data.

Thanks,
Venkat
