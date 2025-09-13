    import java.util.*;
public class B_Button {

    public static void main(String[] args) {
        Scanner sc=new Scanner (System.in);
        int n =sc.nextInt();
        int f = fact(n);
        System.out.println(f+1);
    }
   static int fact(int n )
    {
        if(n==0 ||n==1)
        {
              return 1;
        }

        return n*fact(n-1);
    }
}