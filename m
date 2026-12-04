Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411207;
	b=P/37wXYi+RzYO2S3BWMIHbGTUbWdeR2eSPq9ZlW8rHDCT0gXeDEIga69idf95qovv+VA
	 YMnXu5XZ1/FwZVp1lEZmg0/Hv88ulcCfF8Rr36rE71Tz+leP4jed1ZI6bOWOvNlQBMWCx
	 laHv7YKIE82ns5jENSZMV9Wp1PNXsSp8E7DgW8kRf6EbXkrmUg0JhfU3+SJbdS5rmk7o7
	 IxgukoUNlfizxLw8k+taYbOxd9ufL3/V6It830qb8PkJ/gmcl5twlRJveaFI63bp9AHSM
	 Na3QuWrJ2Ablk/sSsaYoHOwFD+xw/S+DrZtnJLytN2LVyvQKpaQO/y4tHmkUAXNXMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
	b=vJoiEv78Fl7//cw4qIt7m6rnWjyvF31Yjoaf7fMkMUeSnZP0xbpIMPPS4BvwCZI/nvo4
	 fk+6tAI3mvVRJJfkIw8/wVbANKObmQzbUuCeekDAAeNjLKJXzesLlkwjq4SRagx0WLtwD
	 E6ffwY3GCibCvdnEqqOObq/eGFK8etXbjwq7xMbxftT9l6806Ga2YwOHMG8kNNLp9lP5n
	 cfTTK7Qo9n22vtHsPsFCmf2M2sFotluV8UJ73+uoVDy2O08zYTq+Hen/HH3U6TVASbtPe
	 vyLdJoKQjcBEMfZQOgs7ThSC6SGNh/VHd2RDBeOcbk3CBm/ZeWdnD8z41ltJAUy6ybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztbAeFGk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E46D606A32D
	for <linux-ide@vger.kernel.org>; Fri,  4 Dec 2026 19:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E46D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ztbAeFGk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1117484f8f.1
        for <linux-ide@vger.kernel.org>; Fri, 04 Dec 2026 11:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411206; x=1797016006; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
        b=ztbAeFGknF9gtY3DiQADsxsk1oigOoql0oSRhnkZkmQ4yPRGXc6dbj0EMakUG9NAt7
         qdAQoobDiNViF1petWn1MUCt3lL4vQDBYi+PuzxlMiMKXDmLPMaZXCy5B+CwgnAP2RWd
         bJfh56jzBQOHG9SIG4B6whg5akrW6f/u24rVe2+xZk9R+P38SSeR0HzYLk2PIvQGjRc0
         SGBmBRs1x68IlzNOsgrAXi5uZJR1yjGdAH26lPWJiLIXa46DJzDWfIldTOp4v/0bQUIQ
         5Fu21ORQOJENNDyiauss/nKCBT6h4oMnR5Mf7gJzxjscSh3hTh6wMAClezzGOGQjAFO1
         y3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411206; x=1797016006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UAC0/P7uJLwbh8/pJIyvKOB8QBEyof6Z7m7K+NaeOVo=;
        b=IOjneuQNVYghk+LnAISH0Pg0jaK0SbqlFw5H48hGFzFnB8lLEE0DS3UJGyBGbqPSC/
         QYMgbaSDOj21c/wJDdZF6MIjiIkyNUiYMvZMJ+eRrTSzbQysgmyh87XP3N7wGVNsAaLV
         4WaWZ3k3UzBsCporbB0M/FnDTkVoovxFl8F7XMe8QZcLkrbTh//BDEBntlGfgH2JZuxL
         mwJUtJgbeVjHG99COsL+t1LujnEocKH+2dKHDGyMqgSG2ysPy1sWhYmVWj0GP8g208nD
         5/tFTCMUCHdsappd5j4jvltYq/R8iFsh/rfijX9OQC5UP+LF0jA9DveUBFd7RAuA3UFO
         E7Mw==
X-Forwarded-Encrypted: i=1; AL+hErF01efFyM3XHt23d+1B95y5Oc4Zi8oTZQXYmwbeMlOZuYGmIfCkP15Sv2LIewC9rXY3CpJslCGjn40=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYU3qRkE1Ysq+HUTEMx91RZ0zgdx+d2fBxCsb8fJZl0MUo3vjH
	s7mRd0hQEpXblp7eE4P68WqO2NJfeRlRsBapCA8jI5MId1yCBTPq5y5p
X-Gm-Gg: AZFdTZfNJxUNMc3u05VvPM0hnsrwde2NQrXlQ+VdzOfU8JaTAuqKer1Ba4R5Pd8ZNgB
	smhpuSgmFI/1mtiMTJksz/GIg/HV3uw7NiTgGZYGrsWm+qnSGj/4l3CcRJrAGWAmzJEKdCgKJ96
	bBK5+E/3dWzYiaJ+9admVg0QP/2AzksM7wzXbk3EMjDhc2yVbn5iXW2j3O1UIkHKi/6oX8jj8eo
	Mnt+sNccsE1ChA7lKrEXCaoZ+x0jwOfBuTSv5uJfcwjsY8X01Xz8tcG55GurKpHmqVLofA8ihPY
	kA3b8zpMjV3aXqZDxXlTQU00TswAC/caC/4A6ZLQVUiP08aFs0F1CrtKkF3tYPNo68rJL1DvGI+
	J55Ig+35vEzDArtuMfFn4Zn0Xu/vyL99QjBBAD/xLc9YKKNATEdst6x4j9uTvgBJozRhuCbxVat
	IAWEGcSgmJawtztCWFwKy/mEnJ+eDNKqf1M0ebPJ8X7YMrgN7ARQGkwgxpQovWaRfnf5HtsP4WK
	NqwOmthDkRhzeFu/7vkZafRJK/Wie/iY3HViVSNt0uEMy7T5o0eerMAZ2PQVwhssGGxd/HRP14L
	CciEtn5RIafgIZJa0nC7u4MdArSXff7x4MbVARfbu9I7pVkkygDDIW2bqcLc1D7EzciWEg==
X-Received: by 2002:a05:6000:2085:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4d1e8db7b23mr6180472f8f.9.1796411205637;
        Fri, 04 Dec 2026 11:06:45 -0800 (PST)
Received: from gmail.com (mob-194-230-144-43.cgn.sunrise.net. [194.230.144.43])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm6352196f8f.55.2026.12.04.11.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:06:45 -0800 (PST)
Date: Fri, 4 Dec 2026 20:06:43 +0100
From: Vaibhav Gupta <vaibhavgupta40@gmail.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Bjorn Helgaas <helgaas@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>, linux-ide@vger.kernel.org,
	Philipp Stanner <pstanner@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI
 resume
Message-ID: <axMPQyzeo9g6LTfE@gmail.com>
References: <20261203161435.GA814283@bhelgaas>
 <20261203163655.312310-1-weidongw@illinois.edu>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203163655.312310-1-weidongw@illinois.edu>

On Thu, Dec 03, 2026 at 10:36:55AM -0600, Weidong Wang wrote:
> On Thu, Dec 03, 2026 at 10:14:35AM -0600, Bjorn Helgaas wrote:
> > I think a better fix would be to remove ata_pci_device_do_resume() and
> > a lot of the related PCI power management completely.  Most of that
> > should be done by the PCI core itself, without involving the drivers.
> 
> Thanks Bjorn, and thanks Niklas for the offer to help. Moving libata
> to generic power management sounds like the better fix. It touches
> most of the PCI ATA drivers, and without PATA hardware to test on I
> don't think I can do it justice, so I'll leave it to someone who can
> test it rather than send a v2 of this one.
> 
> Weidong

Hello Bjorn and Weidong!

Thanks for the cc Bjorn!

Weidong, thanks for the patch. As Bjorn mentioned above, I tried to move
ata drivers to generic PM but the blocker was testing. One good starting
point would be to test my patches on a VM via QEMU device. If you would
like to, you can do that testing.

Vaibhav
