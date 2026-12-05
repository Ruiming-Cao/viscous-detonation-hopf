import Round2uBatch2482Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2482G144 : Budget r2482Packed 2482 r2482Den 2304 16 1 := by decide +kernel
private theorem r2482G145 : Budget r2482Packed 2482 r2482Den 2320 16 1 := by decide +kernel
private theorem r2482G146 : Budget r2482Packed 2482 r2482Den 2336 16 1 := by decide +kernel
private theorem r2482G147 : Budget r2482Packed 2482 r2482Den 2352 16 1 := by decide +kernel
private theorem r2482G148 : Budget r2482Packed 2482 r2482Den 2368 16 9 := by decide +kernel
private theorem r2482G149 : Budget r2482Packed 2482 r2482Den 2384 16 367 := by decide +kernel
private theorem r2482G150 : Budget r2482Packed 2482 r2482Den 2400 16 146 := by decide +kernel
private theorem r2482G151 : Budget r2482Packed 2482 r2482Den 2416 16 173 := by decide +kernel
private theorem r2482G152 : Budget r2482Packed 2482 r2482Den 2432 16 106 := by decide +kernel
private theorem r2482G153 : Budget r2482Packed 2482 r2482Den 2448 16 66 := by decide +kernel
private theorem r2482G154 : Budget r2482Packed 2482 r2482Den 2464 16 102 := by decide +kernel
private theorem r2482G155 : Budget r2482Packed 2482 r2482Den 2480 16 71 := by decide +kernel
private theorem r2482G156 : Budget r2482Packed 2482 r2482Den 2496 16 100 := by decide +kernel
private theorem r2482G157 : Budget r2482Packed 2482 r2482Den 2512 16 113 := by decide +kernel
private theorem r2482G158 : Budget r2482Packed 2482 r2482Den 2528 16 173 := by decide +kernel
private theorem r2482G159 : Budget r2482Packed 2482 r2482Den 2544 16 168 := by decide +kernel
private theorem r2482G160 : Budget r2482Packed 2482 r2482Den 2560 16 254 := by decide +kernel
private theorem r2482G161 : Budget r2482Packed 2482 r2482Den 2576 16 202 := by decide +kernel
private theorem r2482G162 : Budget r2482Packed 2482 r2482Den 2592 16 404 := by decide +kernel
private theorem r2482G163 : Budget r2482Packed 2482 r2482Den 2608 16 677 := by decide +kernel
private theorem r2482G164 : Budget r2482Packed 2482 r2482Den 2624 16 210 := by decide +kernel
private theorem r2482G165 : Budget r2482Packed 2482 r2482Den 2640 16 790 := by decide +kernel
private theorem r2482G166 : Budget r2482Packed 2482 r2482Den 2656 16 710 := by decide +kernel
private theorem r2482G167 : Budget r2482Packed 2482 r2482Den 2672 16 706 := by decide +kernel
private theorem r2482G168 : Budget r2482Packed 2482 r2482Den 2688 16 26 := by decide +kernel
private theorem r2482G169 : Budget r2482Packed 2482 r2482Den 2704 4 0 := by decide +kernel
private theorem r2482S2304N32 : Budget r2482Packed 2482 r2482Den 2304 32 2 := @join r2482Packed 2482 r2482Den 2304 16 16 1 1 r2482G144 r2482G145
private theorem r2482S2336N32 : Budget r2482Packed 2482 r2482Den 2336 32 2 := @join r2482Packed 2482 r2482Den 2336 16 16 1 1 r2482G146 r2482G147
private theorem r2482S2368N32 : Budget r2482Packed 2482 r2482Den 2368 32 376 := @join r2482Packed 2482 r2482Den 2368 16 16 9 367 r2482G148 r2482G149
private theorem r2482S2400N32 : Budget r2482Packed 2482 r2482Den 2400 32 319 := @join r2482Packed 2482 r2482Den 2400 16 16 146 173 r2482G150 r2482G151
private theorem r2482S2432N32 : Budget r2482Packed 2482 r2482Den 2432 32 172 := @join r2482Packed 2482 r2482Den 2432 16 16 106 66 r2482G152 r2482G153
private theorem r2482S2464N32 : Budget r2482Packed 2482 r2482Den 2464 32 173 := @join r2482Packed 2482 r2482Den 2464 16 16 102 71 r2482G154 r2482G155
private theorem r2482S2496N32 : Budget r2482Packed 2482 r2482Den 2496 32 213 := @join r2482Packed 2482 r2482Den 2496 16 16 100 113 r2482G156 r2482G157
private theorem r2482S2528N32 : Budget r2482Packed 2482 r2482Den 2528 32 341 := @join r2482Packed 2482 r2482Den 2528 16 16 173 168 r2482G158 r2482G159
private theorem r2482S2560N32 : Budget r2482Packed 2482 r2482Den 2560 32 456 := @join r2482Packed 2482 r2482Den 2560 16 16 254 202 r2482G160 r2482G161
private theorem r2482S2592N32 : Budget r2482Packed 2482 r2482Den 2592 32 1081 := @join r2482Packed 2482 r2482Den 2592 16 16 404 677 r2482G162 r2482G163
private theorem r2482S2624N32 : Budget r2482Packed 2482 r2482Den 2624 32 1000 := @join r2482Packed 2482 r2482Den 2624 16 16 210 790 r2482G164 r2482G165
private theorem r2482S2656N32 : Budget r2482Packed 2482 r2482Den 2656 32 1416 := @join r2482Packed 2482 r2482Den 2656 16 16 710 706 r2482G166 r2482G167
private theorem r2482S2688N20 : Budget r2482Packed 2482 r2482Den 2688 20 26 := @join r2482Packed 2482 r2482Den 2688 16 4 26 0 r2482G168 r2482G169
private theorem r2482S2304N64 : Budget r2482Packed 2482 r2482Den 2304 64 4 := @join r2482Packed 2482 r2482Den 2304 32 32 2 2 r2482S2304N32 r2482S2336N32
private theorem r2482S2368N64 : Budget r2482Packed 2482 r2482Den 2368 64 695 := @join r2482Packed 2482 r2482Den 2368 32 32 376 319 r2482S2368N32 r2482S2400N32
private theorem r2482S2432N64 : Budget r2482Packed 2482 r2482Den 2432 64 345 := @join r2482Packed 2482 r2482Den 2432 32 32 172 173 r2482S2432N32 r2482S2464N32
private theorem r2482S2496N64 : Budget r2482Packed 2482 r2482Den 2496 64 554 := @join r2482Packed 2482 r2482Den 2496 32 32 213 341 r2482S2496N32 r2482S2528N32
private theorem r2482S2560N64 : Budget r2482Packed 2482 r2482Den 2560 64 1537 := @join r2482Packed 2482 r2482Den 2560 32 32 456 1081 r2482S2560N32 r2482S2592N32
private theorem r2482S2624N64 : Budget r2482Packed 2482 r2482Den 2624 64 2416 := @join r2482Packed 2482 r2482Den 2624 32 32 1000 1416 r2482S2624N32 r2482S2656N32
private theorem r2482S2304N128 : Budget r2482Packed 2482 r2482Den 2304 128 699 := @join r2482Packed 2482 r2482Den 2304 64 64 4 695 r2482S2304N64 r2482S2368N64
private theorem r2482S2432N128 : Budget r2482Packed 2482 r2482Den 2432 128 899 := @join r2482Packed 2482 r2482Den 2432 64 64 345 554 r2482S2432N64 r2482S2496N64
private theorem r2482S2560N128 : Budget r2482Packed 2482 r2482Den 2560 128 3953 := @join r2482Packed 2482 r2482Den 2560 64 64 1537 2416 r2482S2560N64 r2482S2624N64
private theorem r2482S2304N256 : Budget r2482Packed 2482 r2482Den 2304 256 1598 := @join r2482Packed 2482 r2482Den 2304 128 128 699 899 r2482S2304N128 r2482S2432N128
private theorem r2482S2560N148 : Budget r2482Packed 2482 r2482Den 2560 148 3979 := @join r2482Packed 2482 r2482Den 2560 128 20 3953 26 r2482S2560N128 r2482S2688N20
private theorem r2482S2304N404 : Budget r2482Packed 2482 r2482Den 2304 404 5577 := @join r2482Packed 2482 r2482Den 2304 256 148 1598 3979 r2482S2304N256 r2482S2560N148
theorem r2482Part3 : Budget r2482Packed 2482 r2482Den 2304 404 5577 := r2482S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
