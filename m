Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269845;
	b=DooPwznC6j9KB0yvn4HqtaPxK1nSDSm+gjIkKzdkMdnimbQGTegUaK/xwq8TkskIe26v
	 TsC/rTxgnC7VcZPs7FgjgO6wq+F8tr0kDVDQz0i/MvSPISARz3XXL1cKyjKxmBTl/kvMQ
	 faXDTlraRuaOYKc/AmBujApzNTwf41XAGrqLJNN3WJJNOPV4dt0Az5/Jq89eK+VJT6ZnU
	 yqMCe1FN5uxiYSFRfF/FdfcHacCRe9iw+vXMP/Jqrr6YvLffayhcgfPhz8Wz6u8U4rE03
	 uHupFuHudm+dFEPM/H28ehUXHfTNe0nzYKZfoKeXxnItNCQ/ArLEm6JdBiI5qtxgwPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
	b=GFknvMlf0upW54O3qwp5Oi+gUbg7oVAUafMGNmgcHZZX7352MFn0P4iWLHYwbx+cStgh
	 vIEFZXuYhqN0aJZDj+eI5stPOS9x1ftJoi5d/InXbE45KmbxtwqXfVuWDXWmmdIfI9vUQ
	 Y5P4ZT2YFUGniPokMmz4TZ67CuRGHCp+bIJKp9Gk2uLgWvrqKUdKvQkSHMJHZJg5ZmCNE
	 2KBRqmBlwmToIWl/9vFZggLGziwBvNgjIgImmMIqMSZN6DjKxhW1JDHBsNP/WEsC/lv2E
	 0vI416Z18RzSlFmcI0XW/ZRttpNwcMXuQkuypEptV1/+Tnxmu9RzDCXzqqzopBMXexw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18163606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 26 Dec 2026 07:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18163606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f5dd35dd8so36387831cf.2
        for <linux-watchdog@vger.kernel.org>; Fri, 25 Dec 2026 23:24:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269844; cv=none;
        d=google.com; s=arc-20260327;
        b=Cbn43cJdbJxVcDXcsoJzAR8g7z2UYnKn91wKRkRFbZA6kRTsKNo9Kj9i/r8C8pmeim
         mVe/bUC8Nn+aQAAOE8JKf5Kg4NeoVL8Bc7xBGlTR5Puee09KrMfAz+FKb1xyOLwlslD5
         NYMmYSIgzA+AB124xCAveyEu5teWsIc2Jhg3r/w3dH39zk6cBCCMwE+ZW/UcDpY1R23g
         t7hyBzc2Re1sUkMfXV2zqwbysf2niB6526Yz6CJtGI/1G62E0Vlz9Xafl+/O0a8EpArq
         sZLnScg9Uhc3+t/dB53zrenIPVd2IDZgqF3pzjDfjH8DDJ9pa6OZVTZ0/F6sxuZI06hd
         z1zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        fh=e51/EQjMDj9c3LmrWq/DC5H8u5v232GFYp0HgX7Lcd8=;
        b=qWx2y/80x5F9LOKc7OH6THa+FHiFEvzm+byl2lKpc62ppFjxfDG+ljYuLGtDYWg8ZD
         xqSvlK30zBg1yEF2Le5w3HJ1keDl1Hax8wg51sMO313TUqFtPNq47aExeY3jL6tDqy++
         gPureZLYAq9DgYz6v0P+viGNxQ6haGYd4dIgqzdqAjLS52AYe+eaHIaHzaFHdeUAnbkT
         rdKRkbQAgyxDvJQyYvLZyj3+23rZUG+trIGnAdQlhhtNKG/3pOY+oCDApsaVRC5dMQCe
         Wr5sQA+jO4+11+96STPcfF5TeW4o2U/1JKQe2Fr1YYPUeSJhItal3iv97hIemjMiezVG
         YsBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269844; x=1798874644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=JKDyIFedL5AaSuJRBUF2U0nsZ33x7z7cIsovvH5N4RcoxL/I13hha3gG1zqRCui3MH
         hJdRoHDVqUbyq/PHukiPrE9VEJucV/PHfTDs0jTed6mNxZHmdFF6sWkGvaAzInCuvBHL
         ZjsxnGKkENBSM0y1NqBFePCDlwjFCCe0vJ//TDyclh7Gx4D8jAvuBvRgOYmNdTVhlWut
         4Guow6VzJdQ3HCc9ggZbQfePSWKDHFw2/VtQaIDDFY1tm8wbjXloD7pWZxruFAp8sRJn
         AUqV/9iSe0zNUu6ZggUwIsfEooklICOvWB/dXMHwTQpz1BlIH0wLrcwe7tesU5sRKLRW
         zRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269844; x=1798874644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=ix8zr03vKry45x1C+5lV5HHQpCEJl1JYLbXsbUzmUPHx3ztS5Uo1dMMoWJDs17WUHf
         QA6G2fmZPYMTVY7EWObf32dyMtxuGkZCIV5CEriLOtlCvqWlfE1iDlZRzPff/+4izQpx
         qNu7LzUvGvQsyGuIOwW2CCkaqEk37HF5Sr3xpcqMRw7bko/13W/3wdmmVdhvVvZ9H4Vc
         AVd0mdhU3pop06LN9vcg8kix27SGHhQ7xmy94psZbHz9vP/++icphQyzF/95rVoicWiH
         OD6oevyrZX5sBmNzT7RRvbp5LCg0rlF66EajFVw3/Eq6IHW2YkyHVOwj+8nxWuo+WOFF
         by0g==
X-Forwarded-Encrypted: i=1; AL+hErHJQsFa2uUyy3GetTG+f4eFh52l4cmX46Owv78bC4Coxt9n43/fq2uMCN5ReJs/uv3U1HluP3ocg5iRzvKU/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5yFqHyl3o4XT7iF/WQVC3T+WtlvXwkInRR/V3CtWqjs5DRJTm
	TDL5FvyHQ2YOTckoLBPL7oiyGHAxyFTq4Wu9rRjQjaqAJ32Dt1+avst0fPsge3cZ4hMuby82pWI
	8eSYc1jjvK8IBlM7sDpYEv9wY1lUEqgc=
X-Gm-Gg: AZFdTZfNl45GKjpSzR+rxD0cy4xwp1JxLn6Kw70yKoHW6WaHdfW0onJEu/2XxIHmV3D
	nn9gn7I8Oibj2cnbmOFKrgWOp/JPOYT6NFnfj/NNrrVMQpUWAqQjjmv7VHb91wbAO+jAnoJNj3f
	eyBT4C//JdV6yi43UGNm8JCj8MntIISoKESFdGplAS7s5XpkNALahtRXuWPuiQdDnwJn9ULJLCA
	fJWXZW4ULMmRBj+8uDIa5woi0WbtoVBG6Q6CJxV4nBpCBxwZsLILJ5C9y4o32zeM+2B4kyCtDz4
	vy+EbbREsdcNgTMy76uOZlVH9D8xmZSU92ht26OcmfbwpXzP4LFg8MX4ulwt2e8b4Uafd0jPTtU
	uHwNyjWvCvU0TnNiHDtYeSQD7vA88hodSZFVD8Q/tvI6lJgQSUP0Nopa7AUxESloRbeEyhGt+vd
	/J
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr38075201cf.26.1798269844087; Fri, 25 Dec 2026
 23:24:04 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 16:23:53 +0900
X-Gm-Features: Aa3M54oW9PCAsfXm4RYWj24cH45WGm1VE0QuJ_3j0rD-dFTYghaP4ROH8XhQ_90
Message-ID: <CAKr_iV40R02jCjzfU8JNe9uozKd6c+tJ9EK2RZh3MBsmvhGH_g@mail.gmail.com>
Subject: Re: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Patch series [1] added support for the MT7629 TOPRGU reset controller,
> which made it incompatible with the mediatek,mt6589-wdt fallback
> compatible string.

The MT7629 TOPRGU reset lines are a superset of MT6589's.
I withdraw this series because it was due to my misunderstanding.
Sorry for the noise.

Best regards,
Akari
