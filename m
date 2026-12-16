Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444441;
	b=K8AMNJcfU46zcMdxZ5Bs3rn8fnk9KldnYd6Zuu9zIFyCa1cZwCXFTPr/tYjYNZ5zbYxw
	 7nY0I6j4iyh8AD3hux5KMxBXHTlcHwtjQSeH6ohNHQmsb+9NlJlypszIOe+E54Mzndmxj
	 KVgY/MoUBYjg1k2zY0Bul1FpIn4AwtLOeWqXezsybM+AY2OWcUI3ggoJyLZk3W4B1Hd4o
	 FiqD1RahyoaeqOk72HbFufXtLysyHffLFoSl7nPV3q+vqIyM278Lo+k+upfJo7yHhSINs
	 IbuaROJSDsZjjTpRk+LBiWOvFCObouVkUuNE7gaVVhxaLrudY5wfvUhFp0LGC651Y7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bRVzauGsrnftUawx9Ds0t7XT/k3Vj3oyLo7X59YUZSw=;
	b=ML7HbxMZMtSX/6Oye56n2PFPk4J8lvZPuvM9Px1XMaVzlUCuUirmOd4uScoZcEHpckR6
	 VJgpslvXc7D8ainV0cizkLWYNSMURsYmz63Wa4pAZjoMxfuUlvLKDDc6iMZpJb1HuMEZP
	 pjyKhPhF+sxklPiylmykLziLlNeD7jLzMOjqbra+RZyqLkmDhOVPqhX6NknUNAMS+F3Sg
	 Jy3FFb3QMi8dZwg5ya1WlK66XwFmRL6mMdeBWdZAFbPKG9jR0bhqxDY1p7vm7Prua0gvN
	 ZfBrEIPLGbhvNfTlrPpeZOQWnNiOMBcm4C5BCuPvfArukORXZsRhHOdlTORULwQNmHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqbZA0ck;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC568606A329
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC568606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqbZA0ck
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f01145a64bso821255e0c.2
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444434; x=1798049234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRVzauGsrnftUawx9Ds0t7XT/k3Vj3oyLo7X59YUZSw=;
        b=JqbZA0ckjW9xnQzf0bAvQg0DM4Aa0mOoJcI6mmXZaDfFBVsyTL3mOGMz7dQ41hdKn2
         6yboMyMMv5uVtawzaoF04lZ/3gAKrxQcai7+4desp6Ef65HrYGG1u2AUTIvt4WOeXpvg
         +eaaZKwHQ++2TIR4XVMucH7OKW/4k3Hx3VuJglgLf6K7r9+E620Z4f0gwvLMLZG0YbJq
         IyL0joYW7TNDcPRhxGocYnGx71Cs9f7iJDiePv+yKSzM8EOvOPaRaxVzyoDASaGgnNqa
         T8R7kqoAVhcxEfvSqKbsfUEeIokAluJdWuKZ/PBAbhFyY++6PWR7KWhF6pDa89WHRik4
         Sbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444434; x=1798049234;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRVzauGsrnftUawx9Ds0t7XT/k3Vj3oyLo7X59YUZSw=;
        b=fz/E4Jdt1790nLlVReQxBifQPXxAx+wwvDJSwNbQXUObQF+FiF/MBDT6ofdBCUmUcf
         BK5nYit83jGJ3Ieribc7VIIdkk9qtrA48HaJsmqS0iSMuFwufMfrmGoYtolbK4z83woK
         kSw8lIlVTDtqYpHNBhBeWAVM2IJyDRN4g3DbL+IO6iZfL35BH1hUgzFocpgk9TxR7kIx
         wu8qwhLdBpuQlveHsAHFioK22x7gSV8nUIYOAOxKE1+IZ82XISw/dOeMWh7Q6gZ6mJQQ
         tfgSZLJraqX2NUm7OokbjRGnM20X4d8A22GGCc2eMabNdLhg+ihPsZ01PXL+J2MOQTlu
         OuyQ==
X-Gm-Message-State: AB4q+uFL7vXKv1kF0G9yh8p1RAWltD1wd6yFY9QgKY1q6msmFd+0m65e
	iL4C01NuwqLHbVn6xjqLQALZiRQmma1Be+cBwypbOHVqf27R8LXj2Hzs
X-Gm-Gg: AZFdTZd6Jh+oqXzP2+aiKbyVUGgTQ+ZjZPAlv1czztELre6PkMsJ0ZV68by52pFUN+y
	ABeWIVnAkUUbdj4qD6/lzx+iZoBYKFOSTPfYM6EC4qC7FTucRmZg9hvUH3ofnoXlAzgGyVA9KMV
	7Zl+cb2rmq0KBclR2Um5xhBBTKGBpmg6jsH7sEkNB4VWaM//yYifvPcjRuvqQ18xyF3jr0Wx9jn
	LogB2bnb8dKbAy78g7UlPIW8b8SxuAnrQ9kw4Is40oBdTUFKQ8/XuB2f38UJPlxnuaJFJpn7jVv
	XdGq8eoePaHOGRuO245RSGR7CJ9UyPrztMuni0pMWIUI2OWVJoy9bkX/5BqAPlxusM3zVNggwTy
	aZJcgGd0KXUlCYuFE8GwM/5K+ymNiOA7Qbk1DmKnac4qdjpjtVP9jiNB5V2szDQxeS/75OqNv2F
	bPkeUpNAEl76DUIcSqJIHaEGImRaE4E888mXvmfU/bOhqDMRwtBDFtzr76/GY3kaQPfS9fPZOYx
	vOt516IMgoQ4oy4xjHuC0xGvig5SD1y2cED2pWl6t1yID2BETr5sJ3DIIkarcf3mtUY56lho4n9
	JP41JxwxAhe3pg/atdoInnJOmi6MuSENM5t48WvCbglcBwIHhvYd3t/MaPi0OsJi0nUHCG1wLx6
	T6cpVi7gLmWZOHMsZICkT+asZ
X-Received: by 2002:a05:6122:2988:b0:5f0:4722:1432 with SMTP id 71dfb90a1353d-5f1ab68f43dmr2262621e0c.12.1797444434631;
        Wed, 16 Dec 2026 10:07:14 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:14 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 7/8] python-linux-procfs: Fix the Python 2 syntax in docstrings
Date: Wed, 16 Dec 2026 13:06:51 -0500
Message-ID: <20261216180652.68092-7-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-8-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-8-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:06:03 -0500, Luke Yang wrote:
> python-linux-procfs: Fix the Python 2 syntax in docstrings

Signed-off-by: John Kacur <jkacur@redhat.com>
