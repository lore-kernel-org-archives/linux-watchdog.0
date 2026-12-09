Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796775809;
	b=RzGJ2lsEEUoM4IIxquRdbUnClzC2PqnWJfmmu18HAXZA2MaOcS7mDqm/TaYUzfczkBMA
	 w5hxLAD6zIxScvH66pK8ra+aAvTtiIm/aQjYQC/RCzCUn+jldAA9sAQc0VUiCkrecVWT5
	 ouRF84bX2FMVbK4Bm59G5TYO1XKjukXESuAqZIsLG8ObbBlMSCUssHAEyyF78al938VPD
	 VQQe4gTJErez/eH4x5+jbVULoj+EjZuqvVqduzHHBmwBC8RLrCrc36fAVwcvLAlKFdb+p
	 vLvLn9jflRPtiTP8vHIxQwXD7WldoE630fqv+LgPePrY9eBEAxcWoDkPHHdtkwCGwQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=kLVFz5PcxyisQEUV7gh+jZdSHO684m8W28P5BlbxTzE=;
	b=VI8DDki/gnFBgg+UK32oqereIzt/tCzAVjdVGEr1U+8iMsj91GRG/mC6QhKM3xXx8LOz
	 J/5vQcMFbXdaXcgxQ6VQzLk1sHtwAVJ3Ma5GZ1NQ/QEsqju40jtBdg5UFFi0pftVO6XUe
	 OeXd7zd/FcVyEuQKTAjsaiARW6rgQC6S97evoX2bKT3BDJ8a6VulLaxy+WNreGlHhiDp4
	 3Iu4yl6Du+gtcU6FNo83EL/1yHXYOmLxfhEqINjHhhp7ILKW8r7wp17+s7x6vbx4R5QzR
	 3+605mmQMDNUR4N19D3PYIsOc4KnyL07rpvMaX3dNtUEmst00PTb9zA7ueuwDwM0+3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrLFIQep;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F00F606A31D
	for <linux-watchdog@vger.kernel.org>; Wed,  9 Dec 2026 00:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F00F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrLFIQep
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-843cf077f10so250073a34.1
        for <linux-watchdog@vger.kernel.org>; Tue, 08 Dec 2026 16:23:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796775807; cv=none;
        d=google.com; s=arc-20260327;
        b=lrOykWOSy1H2Qbj+xz9k4nUYxv1fBTudE72rjgz19JHUtwhXbBLlrqB/LXGCETzzV4
         qzIUQGHPmqc7cfacnYLI9s0RsBtbBJsA+9hpRLJnHbj2EEqgPNc8qxyeIA2G0BXEnE3Y
         bD+Y4oHUVQ08apyY4JNeoaHFPlx9QpydTJXnm8Q4M4+IU0bIirx9s17pyuq/cvdCxBDU
         HmfnGnyxzEK6NxtUykUIQOhUv1c7vcUgAFAYmAvm8SWgNazDUMopSDZfvlRfTYiBFRtN
         GiWwpXrih0qEIX2fmliuPrMWtr3U3EPvkJEiOv4kcbcIL/ijDRpmus1iM9FsDgq8CQHk
         uTEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=kLVFz5PcxyisQEUV7gh+jZdSHO684m8W28P5BlbxTzE=;
        fh=04sW7pl2aEFEjMYCiUSLXzSCobRtT3KfbbOvAkMiXnY=;
        b=XxRSZVNSNfMKpF/8LYLpHJeQyq6oOHBftDXe28feJlzJaWUFabZvCF4C1fv2yqT7HN
         Aoime5HwIaYWqU2TGIoIySd8huTGuvfpTTQEtXS897YfIH7JwmsmE3HOSKkqdqVOieRe
         fs+AyWxnKaLn/zc9j2jzHofi0sZiqyuqjS5b7zDFYFR14tGNImnFEOAI15O3T9np3Zde
         0Wm1odHRiMsS4rkv0nJ815K+vsoE9b6ScfJVVPMTygojRztBAazhEpSj1DI/IsEUCaax
         KhbNZltRE6ZNX77Rcu0CZL71GnqayIP+5rpmt26wbq6mIhedvfK6SbFq2l+ZH3VAh4/g
         uv+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796775807; x=1797380607; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLVFz5PcxyisQEUV7gh+jZdSHO684m8W28P5BlbxTzE=;
        b=RrLFIQepnkMNwCL7qCWaei8bODoz4yvK8WWT/AWxnpd7EfqHJ2UiMqgQkM1Fu7nKS/
         A0JbUjBeAjxY7pZqK++8QAkeAp+OCwNEvwvv+DxnMMsaKhrK8ixKbzQwZL3hUWdCZrDw
         wv1f5y4i1CBIWLv/vGmZJg0TXMensm3IO6LiFwKlJOYp8JSB8iHAQup9q1hI07DF7W2D
         Wh0oQD4lvE/WPG1YMh4FnBPxsGZFCJRyqSWQkqIM0dm+MNhKPCaMPGLrXN0kkugbzaeu
         lkZLKBAbIF15D5PK1m94eo60MGJtWGOmc3WXLW7rJ7EcEL4M7mwS3S6IkulJx+d9zYF3
         YwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775807; x=1797380607;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kLVFz5PcxyisQEUV7gh+jZdSHO684m8W28P5BlbxTzE=;
        b=QEijO5vgqtX2HcKgb7iHgeb0epYEhBXgKKXHFreuQVwjIIu3I166nOCcd7idvTSvsI
         yxYL4nhwY24LdO7LkQkMgivfZq0ZbOSCxLnmufHQfxKNUipoSrZAJ73pI0+YeXzMB8Ty
         VQvbX0O+20GbpmOIRaYEFuMcyIuif9NMXC96eA13ZujJVvngX1Gp8Tq2AgkZ1owjiJtZ
         Vb2ZCRgCti13YtNkHVydHlpymQlhua19vljBz2pwx7qy/f8rrY+8lF9JINhJAln6lNb6
         sr5Htl40y1Bp2EaUq3EfYs0V9cCdrz+Cgl3GOwmm20GfIn9WsrCUBvxyxQB5pEuYgqZ+
         lSTw==
X-Gm-Message-State: APuU4Z+Kgne6fwrHsuiRQ7ceBfcgmArmRlDnIh1tzvt7xRTOWbLwI2MM
	0NeSYcS9jU0mFRs/UYqeJUr93Jgj0l5szI1cBruV4oxXV/X4YfaxGvOm59RU3vB4Jc/jvfb5pIs
	GZLYpmISScmQkH9T2/fEBj9du/3IzyMi6GeLK
X-Gm-Gg: AZFdTZfH10aOjCdTBgThomb5GcvrYoVa1Z/HxjtZ0WL3M4AEnuNIYBKgrqxe0VQQuxW
	JX/AiCNI3qLH2Z5MgW1F9a7/ptEKbPy0w5Cc8WDAtGH88rMonuw3L5Xn2cCmCJ+qtHBKqvKHztL
	GgJ1vJK49O9ZTYdmdBoFXFl36HbW/p6S8on1Lt+gkOvHI5kCtES81VJ0a22rn6iP1Bh3wTXc98s
	2fELcuQ/Razs+5p0/aso0pno7YP6OIxQzo0tSneMpGdYpNXlRn/ZyubdvO2BckSjEDje15NZp6m
	tZJSLgZ0uoAoWWvfK4TbNKSHfuu63AJIt5gQ1xNTZkBJ6Yh1dNeq2CQUrB3zFG6kyLax4WBer9E
	flJ04EKOeJ3L2QNspL7G3yIzdNcfpwAQ5c+Ni6BKVScgtO5AaE77xsVqss7Pb6CVv2HtIMwox3C
	MyAhzM4SClXsd17Zk/6XAqxfgq55QXMJ8HlHQRXdD0FFa3CWNFgTKccdRJWmCv+xG9XqPi/Vw0k
	fw5gqyCXQdeip6RYUlcH1YQVSgX42CFdqAu
X-Received: by 2002:a05:6830:264b:b0:862:9deb:85c1 with SMTP id
 46e09a7af769-8643c3f3c32mr728637a34.14.1796775807553; Tue, 08 Dec 2026
 16:23:27 -0800 (PST)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Adam <banko.adam@gmail.com>
Date: Wed, 9 Dec 2026 01:22:50 +0100
X-Gm-Features: Aa3M54qz0FgHKTWVVIV2XPMmugZrQ4buzWFsHd-8f8ZppbV9rhRkz9uOOUOeIsU
Message-ID: <CADzV645QcOFzH7Nub9aSatxkM7No5vxf5r40EWGP4F+OpGqyPw@mail.gmail.com>
Subject: sp5100_tco: HP t630 (Family 15h, efch): BIOS leaves WatchdogTmrEn
 clear, 0xfeb00000 overlaps the GPU BAR
To: Guenter Roeck <linux@roeck-us.net>, Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Guenter, Wim,

Before writing a patch I'd like to ask which direction you would
accept for sp5100_tco on the HP t630 Thin Client.

Hardware: HP t630 Thin Client, BIOS M40 v01.17, AMD GX-420GI
(family 0x15, model 0x60), FCH SMBus 1022:790b rev 0x4a, so the
driver uses the efch layout.

Two things go wrong there with the stock driver:

1. The BIOS leaves PMx00 bit 7 (WatchdogTmrEn) clear. The driver
   then uses 0xfed80b00, and per the code it stops with "Watchdog
   hardware is disabled" if WDTx00 bit 3 is set; I haven't captured
   that log yet. With bit 7 set by hand (PMx00 0x77 -> 0xf7) the
   driver finds the watchdog enabled and it works at 0xfed80b00: a
   forced crash resets the box. BKDG 50742 only documents bit 7 as
   a decode enable; unlike the family 17h PPRs you cited in 2020,
   it has no note that bit 7 also enables the watchdog. So this
   looks like the same behaviour on family 15h, without
   documentation.

2. With bit 7 set, the driver prefers 0xfeb00000, but the BIOS
   places the integrated GPU's register BAR exactly there:

     feb00000-feb3ffff : 0000:00:01.0

   Nothing claims the BAR (amdgpu is blacklisted here, and it
   doesn't request the region anyway), so request_mem_region()
   succeeds and the driver maps the GPU's register BAR; its writes
   would go to the GPU, not the watchdog. I tested the alias
   instead of that path, to avoid writing GPU registers.

I have run this since late September (about ten weeks, 31 boots)
with bit 7 set from userspace and a local patch that skips
0xfeb00000, which is clearly not upstreamable as is. Two options I
see:

A) A DMI quirk for "HP t630 Thin Client", like the GA-78LMT-USB3
   one (though unlike that one it would set bit 7): set bit 7 if
   clear and use only 0xfed80b00.

B) A generic check that skips 0xfeb00000 when it lies inside a PCI
   BAR (so the alias stays the fallback otherwise), plus a DMI quirk
   only for setting bit 7 on this board.

Would you take either of these, or would you rather not have the
driver set bit 7 on family 15h at all? I can test on the t630 and
send the patch.

Disclosure: most of the analysis of the driver and the AMD
documentation, and most of this mail, came from Claude Opus 5.5.
This is my first kernel contribution, and I trusted Claude on the
details. What I can vouch for is my own box: the watchdog works
there with the setup described above and has reset it after a
forced crash. Please weigh the rest accordingly; I'm happy to run
whatever tests help.

Thanks,
Adam Banko
