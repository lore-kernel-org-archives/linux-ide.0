Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302069;
	b=OnPcv3t8q3o12UGfuo2wVJ0HAPwfoclGP9TMFegbhd5SjGRifH7f2tthMOPJIdAbLLO8
	 iM/2U2XZWLnT42/hIrodalKk+5XKVxjEIW2+/xVQnRlGzfgQUYTSVhNQwLfYUhFWFnwSw
	 LA2EF2MtQqBFful0gnEXO7UiK38FtdQls8xImXk+vTts3ZZKbgsgcovhOR1h0TyHQGk8a
	 eZSxa2oGyTE0mP4gfE+62F6lpSvWUMDh8aFh1DuMFHhEKDPex6OtFoQmxchbSDTljST6W
	 vqKSUifA6jx5Q9JLETcxAIwdcUROIex2uwwAw+FqwndATGQEqW83fjdlSpDNGGXaDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
	b=3WmbJcbj26vaMvmjFvZD31+nUG92bdbih2UJqwYfol59uvY3d3+g4VQFMzuAxr1UHwO6
	 Kh2JSeM4humaQCWKEi1Sdjc4qRmXg3m9nj1UwEx6yefnYNy5eGKqFEFCWXQAX1zFn43xO
	 w5VIcDTfeGb665JDI2r2rC6GM0sb9KArQgUTBN/81OO5JTC0Sb9CPXAe2Kr/BlooE3QQF
	 r0Acmoi0eEqxLWmhlcj4b8SE42RT1AzylL/pVNmezV5KU2Ljk3rpi2YjA+uEKbwDfFP3l
	 O6didGA8bOf6fopRc/QasXxiJiGcFeTSH1pSgozjcyL8EWZDQifvT48NEI3hIPe2hxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIORR64W;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24A2606A337
	for <linux-ide@vger.kernel.org>; Thu,  3 Dec 2026 12:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIORR64W
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7380633a12.0
        for <linux-ide@vger.kernel.org>; Thu, 03 Dec 2026 04:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302068; x=1796906868; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
        b=tIORR64Wdh63MydbpQGxbO9mRgKCSRZv+5AB1WPclv/yB3UNWvNIBHFly4ZMAnXcUQ
         o0X4sugbYlQZKDGOsg+gV+mdlVuYmwMtDiOzzueGdVeh1gCVa5B5ohE3869mrkSHwsjQ
         H6TLFTxq+CJZmbEWa8sNkUY5i45QQTPTdXDxnNItFfd5EzxdaoGBNRNaRTASMj5iRu0V
         YnzDUg6S9+vpbiZSZeS7YPkMOt6SLXAQ0xjgmrw1N0x0Xujf3KRWJ4EKlhuWUH1AWheH
         mfxNrIPpJ28yYuTtOC7dnQM991dahOIjAoRaGss3hNUIgOPQVMuWHaotR9T/1KnOihQ0
         wLIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302068; x=1796906868;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4x9r7MLZ3P6K7CElqHLa2Izsc2ENLKUalb2ucyK22s=;
        b=fwiP3jm+nFSj2feTFsu5cAs69guENFJp3AyEt/Og7AgxTKj7g9DFwV2N9rQh/0o8QC
         V4v4Hnm6itTaqJ6w71Q3zDyoI/FL/u0ddO5xy/i26A8Ta6kRR8tn3TLOuZo0e/TlPPGN
         LeKbmpWk1WC+nLxEIzU00/7MYVknryHdEPsAFb2DvWq1vruKBA7kL+R/RyHcrOc493WV
         GjfukBRW9FTmtKhNPMC/Rh4dzoDhi0jF6IcpJDG1PoFGZyYWbuhSLr+PYikSBW76v/4b
         FugEZeQEzmdil/vfXQOyqfOjJZRey3uxEMyXJnPG+IC0vhl6o8nW/cAcaUeYsFslaI91
         nUzA==
X-Forwarded-Encrypted: i=1; AL+hErEHsrm8vfROI8+eIk2tiNGvK/Gsedh3SC19gqMOmj9kg4F5Gvli3unLojORTFz2QF3tVW0MjvCTA/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cyh2lsLT4ymvej5JEQP78o/XG00h3q9Hod38J0fK/1Wy6Te3T
	2SVrg6BEKjCU255fyCoXtiRN+eKm4/h2MowoUvob0+1Swbn1y3mMS8mOesRGRABg
X-Gm-Gg: AZFdTZf43doLaXH1wnpXfTJ6sHX97+v2HP3UaB9YQJrqwGNNvwhOaQgZPNGRsTPrQTh
	3qucxmS9a7/6L7ReWxxN/kUr2RUNQcBTTBTun8YUc9QAeO/3TykyaXwBIrF0SISYYC3TTO4GAjS
	Umjwlh7+crWLYiG/kKzXaf11j6BeLkpbwy5/nPkw0Zq9qgNzShbmOZB7dICjPyrgP50X0tN3UJZ
	v5Rzxiwxg3FHwc+V7/HKYh57izn0+LWoS3EZhB9k/qDFcqyjn8yu0tnZuoRkcmuhtZ3BDabjEDu
	9O1Q8gVd8hsp0gDGNJZy9+AymG3Frh7Ud0wdtUkt57D4QWRpDjdbKvKwTzWS8ZM3Uwr5lRtUy52
	dOlQ78ruzzs34E0EtsbFlU9MSumdwef2EQ0+Y2YRHblVYhCkk+BN5N+LsIT9dtWOPlXe4dhyIhr
	VV6C2UxPf85JkD+heDaImA7UUZjhXsOlHxTUEVEuSvj0A52QfT2VAv9Q7GxSwThwqYa3pcgSwje
	x8RpZTcDTeEpNCK7AT09aGonijJqu2bc/6r2CTGkDQaeW2M8MWoiCnxChD3wXY+4XUe7HZVkGhi
	EloATCZppPdsRP+d6nHj0waWEwI=
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr41221824a91.66.1796302068221;
        Thu, 03 Dec 2026 04:47:48 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm23853022a12.13.2026.12.03.04.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:47 -0800 (PST)
Date: Thu, 3 Dec 2026 20:47:41 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Niklas Cassel <cassel@kernel.org>, Hongxing Zhu <hongxing.zhu@nxp.com>
Cc: Frank Li <frank.li@nxp.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Damien Le Moal <dlemoal@kernel.org>, "linux-ide@vger.kernel.org" <linux-ide@vger.kernel.org>, 
	"imx@lists.linux.dev" <imx@lists.linux.dev>, Inochi Amaoto <inochiama@gmail.com>
Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Message-ID: <axFk2I8qqzLxQXI6@inochi.infowork>
References: <20261130063607.294823-1-inochiama@gmail.com>
 <20261130063607.294823-9-inochiama@gmail.com>
 <173fe224-6ec9-4f40-b63c-b2d88887901f@kernel.org>
 <aw0oMxRItHlSB_Da@inochi.infowork>
 <aw1a76ZPBh5EA8N2@ryzen>
 <GV2PR04MB1201951A2671E277C885BA5EF8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
 <axFjRdXuahpGEI3A@ryzen>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axFjRdXuahpGEI3A@ryzen>

On Thu, Dec 03, 2026 at 01:40:37PM +0100, Niklas Cassel wrote:
> On Tue, Dec 01, 2026 at 07:02:06AM +0000, Hongxing Zhu wrote:
> > > -----Original Message-----
> > > From: Niklas Cassel <cassel@kernel.org>
> > > Sent: Monday, November 30, 2026 7:16 PM
> > > To: Frank Li <frank.li@nxp.com>; Vladimir Oltean <vladimir.oltean@nxp.com>;
> > > Hongxing Zhu <hongxing.zhu@nxp.com>
> > > Cc: Damien Le Moal <dlemoal@kernel.org>; linux-ide@vger.kernel.org;
> > > imx@lists.linux.dev; Inochi Amaoto <inochiama@gmail.com>
> > > Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
> > > PHYs
> 
> (snip)
> 
> > > it would be nice if we could get a Tested-by from someone with HW.
> > Hi Niklas:
> > I run the tests on i.MX8QM MEK board based on v7.4-rc1 plus this patch-set.
> > Tested-by: Richard Zhu <hongxing.zhu@nxp.com> on i.MX8QM MEK with v7.4-rc1
> 
> Thank you Richard!
> 
> Since we have confirmation that this does not break i.MX boards,
> feel free to take this patch via the PHY tree, since it depends
> on the bulk API addition:
> 
> Acked-by: Niklas Cassel <cassel@kernel.org>

Thanks for the test and ack.

Regards,
Inochi
